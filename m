From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/51] paperclip: qualify cleared-environment process probe
Date: Sat, 26 Sep 2026 21:00:50 +0000
Message-ID: <567242.patch.265a4f8a14dc@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/265a4f8a14dce47338224dd997d8060c3e041799
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperclip/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 0fd0d3ecf7de..735570159807 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -72,6 +72,9 @@ let
     postPatch = ''
       substituteInPlace runner/crates/runner-core/tests/process_supervisor.rs \
         --replace-fail '"/usr/bin/which"' '"${which}/bin/which"'
+      # This process-exit probe clears PATH before spawning kill.
+      substituteInPlace runner/crates/runner-core/tests/native_provider_backend.rs \
+        --replace-fail 'Command::new("kill")' 'Command::new("${procps}/bin/kill")'
       substituteInPlace runner/crates/runner-core/src/process_supervisor.rs \
         --replace-fail 'Command::new("kill")' 'Command::new("${procps}/bin/kill")'
     '';
