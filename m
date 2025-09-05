From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] installShellFiles.tests: Add elvish to tests
Date: Fri, 05 Sep 2025 14:38:06 +0000
Message-ID: <440440.patch.1afd58fe4767@nixpkgs.nixlore.dev>
In-Reply-To: <440440@nixpkgs.nixlore.dev>
References: <440440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440440/commits/1afd58fe47678ad92ae43a5673618d2b8a52d6cb
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/installShellFiles/tests/install-completion-cmd.nix    | 5 ++++-
 .../in/installShellFiles/tests/install-completion-fifo.nix   | 4 +++-
 .../installShellFiles/tests/install-completion-inference.nix | 4 +++-
 .../in/installShellFiles/tests/install-completion-name.nix   | 5 ++++-
 4 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/installShellFiles/tests/install-completion-cmd.nix b/pkgs/by-name/in/installShellFiles/tests/install-completion-cmd.nix
index 78bf08277832..cef1dfffe2c2 100644
--- a/pkgs/by-name/in/installShellFiles/tests/install-completion-cmd.nix
+++ b/pkgs/by-name/in/installShellFiles/tests/install-completion-cmd.nix
@@ -15,16 +15,19 @@ runCommandLocal "install-shell-files--install-completion-cmd"
     echo baz > baz.fish
     echo qux > qux.fish
     echo buzz > buzz.nu
+    echo corge > corge.elv
 
     installShellCompletion \
       --cmd foobar --bash foo.bash \
       --zsh bar.zsh \
       --fish baz.fish --name qux qux.fish \
-      --nushell --cmd buzzbar buzz.nu
+      --nushell --cmd buzzbar buzz.nu \
+      --elvish --cmd grault corge.elv
 
     cmp foo.bash $out/share/bash-completion/completions/foobar.bash
     cmp bar.zsh $out/share/zsh/site-functions/_foobar
     cmp baz.fish $out/share/fish/vendor_completions.d/foobar.fish
     cmp qux.fish $out/share/fish/vendor_completions.d/qux
     cmp buzz.nu $out/share/nushell/vendor/autoload/buzzbar.nu
+    cmp corge.elv $out/share/elvish/completions/grault.elv
   ''
diff --git a/pkgs/by-name/in/installShellFiles/tests/install-completion-fifo.nix b/pkgs/by-name/in/installShellFiles/tests/install-completion-fifo.nix
index d9a4d98b9422..1427d424a0f5 100644
--- a/pkgs/by-name/in/installShellFiles/tests/install-completion-fifo.nix
+++ b/pkgs/by-name/in/installShellFiles/tests/install-completion-fifo.nix
@@ -14,10 +14,12 @@ runCommandLocal "install-shell-files--install-completion-fifo"
       --bash --name foo.bash <(echo foo) \
       --zsh --name _foo <(echo bar) \
       --fish --name foo.fish <(echo baz) \
-      --nushell --name foo.nu <(echo bucks)
+      --nushell --name foo.nu <(echo bucks) \
+      --elvish --name foo.elv <(echo qux)
 
     [[ $(<$out/share/bash-completion/completions/foo.bash) == foo ]] || { echo "foo.bash comparison failed"; exit 1; }
     [[ $(<$out/share/zsh/site-functions/_foo) == bar ]] || { echo "_foo comparison failed"; exit 1; }
     [[ $(<$out/share/fish/vendor_completions.d/foo.fish) == baz ]] || { echo "foo.fish comparison failed"; exit 1; }
     [[ $(<$out/share/nushell/vendor/autoload/foo.nu) == bucks ]] || { echo "foo.nu comparison failed"; exit 1; }
+    [[ $(<$out/share/elvish/completions/foo.elv) == qux ]] || { echo "foo.elv comparison failed"; exit 1; }
   ''
diff --git a/pkgs/by-name/in/installShellFiles/tests/install-completion-inference.nix b/pkgs/by-name/in/installShellFiles/tests/install-completion-inference.nix
index e9b87e028eea..42c239fdaef1 100644
--- a/pkgs/by-name/in/installShellFiles/tests/install-completion-inference.nix
+++ b/pkgs/by-name/in/installShellFiles/tests/install-completion-inference.nix
@@ -14,11 +14,13 @@ runCommandLocal "install-shell-files--install-completion-inference"
     echo bar > bar.zsh
     echo baz > baz.fish
     echo buzz > buzz.nu
+    echo corge > corge.elv
 
-    installShellCompletion foo.bash bar.zsh baz.fish buzz.nu
+    installShellCompletion foo.bash bar.zsh baz.fish buzz.nu corge.elv
 
     cmp foo.bash $out/share/bash-completion/completions/foo.bash
     cmp bar.zsh $out/share/zsh/site-functions/_bar
     cmp baz.fish $out/share/fish/vendor_completions.d/baz.fish
     cmp buzz.nu $out/share/nushell/vendor/autoload/buzz.nu
+    cmp corge.elv $out/share/elvish/completions/corge.elv
   ''
diff --git a/pkgs/by-name/in/installShellFiles/tests/install-completion-name.nix b/pkgs/by-name/in/installShellFiles/tests/install-completion-name.nix
index ebf09f5b207e..fd276d1c0d24 100644
--- a/pkgs/by-name/in/installShellFiles/tests/install-completion-name.nix
+++ b/pkgs/by-name/in/installShellFiles/tests/install-completion-name.nix
@@ -14,15 +14,18 @@ runCommandLocal "install-shell-files--install-completion-name"
     echo bar > bar
     echo baz > baz
     echo bucks > bucks
+    echo corge > corge
 
     installShellCompletion \
       --bash --name foobar.bash foo \
       --zsh --name _foobar bar \
       --fish baz \
-      --nushell --name foobar.nu bucks
+      --nushell --name foobar.nu bucks \
+      --elvish --name grault.elv corge
 
     cmp foo $out/share/bash-completion/completions/foobar.bash
     cmp bar $out/share/zsh/site-functions/_foobar
     cmp baz $out/share/fish/vendor_completions.d/baz
     cmp bucks $out/share/nushell/vendor/autoload/foobar.nu
+    cmp corge $out/share/elvish/completions/grault.elv
   ''
