From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: 7.0.10 -> 8.0.2
Date: Mon, 29 Dec 2025 20:59:56 +0000
Message-ID: <472650.rc2651767283@nixpkgs.nixlore.dev>
In-Reply-To: <472650.rc2637049896@nixpkgs.nixlore.dev>
References: <472650@nixpkgs.nixlore.dev> <472650.rc2637049896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472650#discussion_r2651767283
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suricata/suricatasc-socket-path.patch b/pkgs/by-name/su/suricata/suricatasc-socket-path.patch
> @@ -0,0 +1,18 @@
> +diff --git a/rust/suricatasc/src/unix/main.rs b/rust/suricatasc/src/unix/main.rs
> +--- a/rust/suricatasc/src/unix/main.rs
> ++++ b/rust/suricatasc/src/unix/main.rs
> +@@ -25,14 +25,10 @@ struct Args {
> + }
> +
> + pub fn main() -> Result<(), Box<dyn std::error::Error>> {
> +-    let localstatedir = option_env!("LOCALSTATEDIR");

what platform did tests fail on ? passes for me on x86-linux
```
[nix-shell:~/.cache/nixpkgs-review/pr-472650/nixpkgs]$ git diff
diff --git a/pkgs/by-name/su/suricata/package.nix b/pkgs/by-name/su/suricata/package.nix
index 3bf98c821716..0416798a4fc7 100644
--- a/pkgs/by-name/su/suricata/package.nix
+++ b/pkgs/by-name/su/suricata/package.nix
@@ -46,8 +46,6 @@ stdenv.mkDerivation rec {
   };

   patches = [
-    # Fix suricatasc socket path
-    ./suricatasc-socket-path.patch
   ]
   ++ lib.optionals stdenv.hostPlatform.is64bit [ ./bpf_stubs_workaround.patch ];

diff --git a/pkgs/by-name/su/suricata/suricatasc-socket-path.patch b/pkgs/by-name/su/suricata/suricatasc-socket-path.patch
deleted file mode 100644
index 18d0087f87de..000000000000
--- a/pkgs/by-name/su/suricata/suricatasc-socket-path.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/rust/suricatasc/src/unix/main.rs b/rust/suricatasc/src/unix/main.rs
---- a/rust/suricatasc/src/unix/main.rs
-+++ b/rust/suricatasc/src/unix/main.rs
-@@ -25,14 +25,10 @@ struct Args {
- }
-
- pub fn main() -> Result<(), Box<dyn std::error::Error>> {
--    let localstatedir = option_env!("LOCALSTATEDIR");
--
-     let args = Args::parse();
-
-     let socket_filename = if let Some(filename) = args.socket {
-         filename.to_string()
--    } else if let Some(localstatedir) = localstatedir {
--        format!("{localstatedir}/suricata-command.socket")
-     } else {
-         DEFAULT_SC_PATH.to_string()
-     };

[nix-shell:~/.cache/nixpkgs-review/pr-472650/nixpkgs]$ nix-build -A suricata
/nix/store/kbihwi55zv646xrzvl8i3p4kqc4fz5dg-suricata-8.0.2
```
