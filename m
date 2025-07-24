From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir-ls: fix elixir executable in path
Date: Thu, 24 Jul 2025 14:08:32 +0000
Message-ID: <428066.patch.b4eee17286a2@nixpkgs.nixlore.dev>
In-Reply-To: <428066@nixpkgs.nixlore.dev>
References: <428066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428066/commits/b4eee17286a2a4b616b144ef018071f8aee8e60b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/elixir-ls/launch.sh.patch | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/elixir-ls/launch.sh.patch b/pkgs/development/beam-modules/elixir-ls/launch.sh.patch
index b497720e4bd9..ebbac1997fa4 100644
--- a/pkgs/development/beam-modules/elixir-ls/launch.sh.patch
+++ b/pkgs/development/beam-modules/elixir-ls/launch.sh.patch
@@ -1,5 +1,5 @@
 diff --git c/scripts/launch.sh w/scripts/launch.sh
-index 21afbb1e..6b61f0b4 100755
+index 21afbb1e..8bc5c382 100755
 --- c/scripts/launch.sh
 +++ w/scripts/launch.sh
 @@ -1,125 +1,4 @@
@@ -129,7 +129,7 @@ index 21afbb1e..6b61f0b4 100755
  
  # In case that people want to tweak the path, which Elixir to use, or
  # whatever prior to launching the language server or the debug adapter, we
-@@ -138,29 +17,18 @@ fi
+@@ -138,29 +17,22 @@ fi
  # script so we can correctly configure the Erlang library path to
  # include the local .ez files, and then do what we were asked to do.
  
@@ -166,4 +166,8 @@ index 21afbb1e..6b61f0b4 100755
 +ELX_STDLIB_PATH=${ELX_STDLIB_PATH:-@elixir@/lib/elixir}
 +export ELX_STDLIB_PATH
 +
++# ensure our elixir is in the path
++PATH="@elixir@/bin:$PATH"
++export PATH
++
 +source "$SCRIPTPATH/exec.bash"
