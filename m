From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] redmine: Remove windows targets from bundler platforms
Date: Fri, 10 Jul 2026 00:28:56 +0000
Message-ID: <540152.patch.c57d218fbe6f@nixpkgs.nixlore.dev>
In-Reply-To: <540152@nixpkgs.nixlore.dev>
References: <540152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540152/commits/c57d218fbe6fa07ff9a83a59fa23ab7892f32bbd
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only support the `ruby` target and no native targets.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/re/redmine/update.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/re/redmine/update.sh b/pkgs/by-name/re/redmine/update.sh
index 11ad8e6e5b25..0a67e9dd88e7 100755
--- a/pkgs/by-name/re/redmine/update.sh
+++ b/pkgs/by-name/re/redmine/update.sh
@@ -15,6 +15,10 @@ for file in "gemset.nix" "Gemfile.lock"; do
 done
 
 bundle lock --add-platform ruby
+bundle lock --remove-platform mingw
+bundle lock --remove-platform x64_mingw
+bundle lock --remove-platform mswin
+bundle lock --remove-platform windows
 bundle lock --remove-platform aarch64-linux
 bundle lock --remove-platform aarch64-linux-gnu
 bundle lock --remove-platform aarch64-linux-musl
