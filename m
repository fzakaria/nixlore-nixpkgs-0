From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSEnv: make output store paths from derivations writable
Date: Mon, 27 Apr 2026 21:36:10 +0000
Message-ID: <514211.patch.370cd6d53d72@nixpkgs.nixlore.dev>
In-Reply-To: <514211@nixpkgs.nixlore.dev>
References: <514211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514211/commits/370cd6d53d720809ee71270ed2f9b1259cee1e4a
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes FHS wrappers behave more like normal programs when used
inside derivations. Instead of failing to write to "$out" claiming it's
"read only", they'll now succeed!
---
 pkgs/build-support/build-fhsenv-bubblewrap/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 214656bbb955..63cda069dda2 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -242,6 +242,14 @@ let
         fi
       done
 
+      # Make output store paths from derivations writable.
+      # Intentional word splitting.
+      for output in $outputs; do
+          if [ -e "''${!output}" ]; then
+              auto_mounts+=(--bind "''${!output}" "''${!output}")
+          fi
+      done
+
       declare -a x11_args
       # Always mount a tmpfs on /tmp/.X11-unix
       # Rationale: https://github.com/flatpak/flatpak/blob/be2de97e862e5ca223da40a895e54e7bf24dbfb9/common/flatpak-run.c#L277
