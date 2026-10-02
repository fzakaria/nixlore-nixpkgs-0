From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] eternal-terminal: fix darwin build failure
Date: Fri, 02 Oct 2026 14:05:28 +0000
Message-ID: <569461.patch.286af8e655b5@nixpkgs.nixlore.dev>
In-Reply-To: <569461@nixpkgs.nixlore.dev>
References: <569461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569461/commits/286af8e655b5e950557645c6cd4c402b40a29ef4
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vendored ThreadPool library uses std::result_of, removed in C++20.
Patch the sources to replace usage with std::invoke_result.
---
 pkgs/by-name/et/eternal-terminal/package.nix  |  1 +
 .../thread-pool-c++20-result-of.patch         | 30 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/et/eternal-terminal/thread-pool-c++20-result-of.patch

diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
index c9efa3e98e8b..3e5488c92d07 100644
--- a/pkgs/by-name/et/eternal-terminal/package.nix
+++ b/pkgs/by-name/et/eternal-terminal/package.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./cmake-cxx-version.patch
+    ./thread-pool-c++20-result-of.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/et/eternal-terminal/thread-pool-c++20-result-of.patch b/pkgs/by-name/et/eternal-terminal/thread-pool-c++20-result-of.patch
new file mode 100644
index 000000000000..da7df85a9be4
--- /dev/null
+++ b/pkgs/by-name/et/eternal-terminal/thread-pool-c++20-result-of.patch
@@ -0,0 +1,30 @@
+--- 1/external_imported/ThreadPool/ThreadPool.h
++++ 2/external_imported/ThreadPool/ThreadPool.h
+@@ -10,13 +10,14 @@
+ #include <future>
+ #include <functional>
+ #include <stdexcept>
++#include <type_traits>
+ 
+ class ThreadPool {
+ public:
+     ThreadPool(size_t);
+     template<class F, class... Args>
+     auto enqueue(F&& f, Args&&... args) 
+-        -> std::future<typename std::result_of<F(Args...)>::type>;
++        -> std::future<typename std::invoke_result<F, Args...>::type>;
+     ~ThreadPool();
+ private:
+     // need to keep track of threads so we can join them
+@@ -61,9 +62,9 @@ inline ThreadPool::ThreadPool(size_t threads)
+ // add new work item to the pool
+ template<class F, class... Args>
+ auto ThreadPool::enqueue(F&& f, Args&&... args) 
+-    -> std::future<typename std::result_of<F(Args...)>::type>
++    -> std::future<typename std::invoke_result<F, Args...>::type>
+ {
+-    using return_type = typename std::result_of<F(Args...)>::type;
++    using return_type = typename std::invoke_result<F, Args...>::type;
+ 
+     auto task = std::make_shared< std::packaged_task<return_type()> >(
+             std::bind(std::forward<F>(f), std::forward<Args>(args)...)
