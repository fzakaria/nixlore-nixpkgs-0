From: "Iain Lane" <iain@orangesquash.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-stack: distribute the agent skill
Date: Mon, 03 Aug 2026 10:18:04 +0000
Message-ID: <548750.patch.50d632607e25@nixpkgs.nixlore.dev>
In-Reply-To: <548750@nixpkgs.nixlore.dev>
References: <548750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548750/commits/50d632607e258e09b71cadc1cec1ba85802687ff
X-GitHub-Login: iainlane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gh-stack includes a skill that teaches coding agents how to use the CLI,
but the package currently installs only the executable. Users must fetch
the skill separately, which can leave it out of sync with the packaged
CLI version.

Install the upstream SKILL.md at `share/skills/gh-stack/gh-stack`,
following the emerging consensus in #547426. This makes the skill
available from the package and keeps it on the same release as the CLI.

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/gh/gh-stack/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gh/gh-stack/package.nix b/pkgs/by-name/gh/gh-stack/package.nix
index c1b76a48d624..b3f836cde536 100644
--- a/pkgs/by-name/gh/gh-stack/package.nix
+++ b/pkgs/by-name/gh/gh-stack/package.nix
@@ -30,6 +30,10 @@ buildGoModule (finalAttrs: {
     "-X=github.com/github/gh-stack/cmd.Version=${finalAttrs.version}"
   ];
 
+  postInstall = ''
+    install -Dm444 skills/gh-stack/SKILL.md $out/share/skills/gh-stack/gh-stack/SKILL.md
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
