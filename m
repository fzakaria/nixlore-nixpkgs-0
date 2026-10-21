From: "Samuel Meenzen" <samuel@meenzen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zammad: fix gpg-agent failing to start
Date: Wed, 21 Oct 2026 09:55:26 +0000
Message-ID: <576760.patch.87957e9eeaee@nixpkgs.nixlore.dev>
In-Reply-To: <576760@nixpkgs.nixlore.dev>
References: <576760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576760/commits/87957e9eeaeed8a08922b9f6894add1542f834f9
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zammad creates temporary GnuPG homes below Rails.root/tmp, which is a
symlink inside the nix store. The resulting gpg-agent socket path
exceeds the 108 byte limit for unix sockets, so the agent fails to
start and every operation involving a secret key fails. Resolve the
symlink so the keyrings are created below the data directory instead.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/za/zammad/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 9cc3ca48a241..604af56be5b5 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -37,6 +37,12 @@ let
       sed -i -e "s|ruby 3.4.[0-9]\+p[0-9]\+|ruby ${ruby.version}|" Gemfile.lock
       sed -i -e "s|3.4.[0-9]\+|${ruby.version}|" .ruby-version
       ${jq}/bin/jq '. += {name: "Zammad", version: "${version}"}' package.json | ${moreutils}/bin/sponge package.json
+
+      # tmp/ is a symlink into the data directory. Resolve it, otherwise the
+      # gpg-agent socket path below the nix store exceeds the 108 byte limit
+      # for unix sockets and the agent fails to start.
+      substituteInPlace lib/secure_mailing/pgp/tool/exec.rb \
+        --replace-fail "Rails.root.join('tmp')" "File.realpath(Rails.root.join('tmp'))"
     '';
   };
 
