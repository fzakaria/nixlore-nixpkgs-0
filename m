From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: 7.0.10 -> 8.0.2
Date: Tue, 30 Dec 2025 04:43:32 +0000
Message-ID: <472650.rc2652203933@nixpkgs.nixlore.dev>
In-Reply-To: <472650.rc2637049896@nixpkgs.nixlore.dev>
References: <472650@nixpkgs.nixlore.dev> <472650.rc2637049896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472650#discussion_r2652203933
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

@liberodark i got nixos tests passing using this 

```
[nix-shell:~/.cache/nixpkgs-review/pr-472650-1/nixpkgs]$ git diff
diff --git a/pkgs/by-name/su/suricata/package.nix b/pkgs/by-name/su/suricata/package.nix
index 3bf98c821716..a352b5292c81 100644
--- a/pkgs/by-name/su/suricata/package.nix
+++ b/pkgs/by-name/su/suricata/package.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation rec {

   patches = [
     # Fix suricatasc socket path
-    ./suricatasc-socket-path.patch
   ]
   ++ lib.optionals stdenv.hostPlatform.is64bit [ ./bpf_stubs_workaround.patch ];

@@ -140,18 +139,8 @@ stdenv.mkDerivation rec {
   doCheck = true;

   installFlags = [
-    "e_datadir=\${TMPDIR}"
-    "e_localstatedir=\${TMPDIR}"
-    "e_logdir=\${TMPDIR}"
-    "e_logcertsdir=\${TMPDIR}"
-    "e_logfilesdir=\${TMPDIR}"
-    "e_rundir=\${TMPDIR}"
-    "e_sghcachedir=\${TMPDIR}"
-    "e_sysconfdir=\${out}/etc/suricata"
-    "e_sysconfrulesdir=\${out}/etc/suricata/rules"
-    "localstatedir=\${TMPDIR}"
-    "runstatedir=\${TMPDIR}"
-    "sysconfdir=\${out}/etc"
+    "DESTDIR=\${out}"
+    "prefix=/"
   ];
```

don't know enough about suricata to test it's functionality, maybe you can do it
