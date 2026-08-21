From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] discord: add custom commit message to update script
Date: Fri, 21 Aug 2026 09:36:04 +0000
Message-ID: <554995.patch.fb2e88a8654c@nixpkgs.nixlore.dev>
In-Reply-To: <554995@nixpkgs.nixlore.dev>
References: <554995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554995/commits/fb2e88a8654c557610c3302c6da8076d70e3d066
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/discord/update.py      | 27 ++++++++++++++++++-
 .../instant-messengers/discord/wrapper.nix    |  5 +++-
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/update.py b/pkgs/applications/networking/instant-messengers/discord/update.py
index 71dd5b665907..df41fdac1811 100755
--- a/pkgs/applications/networking/instant-messengers/discord/update.py
+++ b/pkgs/applications/networking/instant-messengers/discord/update.py
@@ -123,10 +123,35 @@ def main():
     for v in variants:
         sources[serialize_variant(v)] = asdict(fetch_distro_source(v))
 
-    with open(os.path.join(os.path.dirname(__file__), "sources.json"), "w") as f:
+    sources_path = os.path.join(os.path.dirname(__file__), "sources.json")
+
+    with open(sources_path , 'r') as file:
+        old_versions = json.load(file)
+
+    with open(sources_path , "w") as f:
         json.dump(sources, f, indent=2, sort_keys=True)
         f.write("\n")
 
+    commitInfo = [{
+        "attrPath": "discord",
+        "oldVersion": old_versions["linux-stable"]["version"],
+        "newVersion": sources["linux-stable"]["version"],
+        "files": [ sources_path ],
+        "commitMessage": "discord: update various",
+        "commitBody": (
+            f"discord-canary: {old_versions["linux-canary"]["version"]} -> {sources["linux-canary"]["version"]}\n"
+            f"discord-development: {old_versions["linux-development"]["version"]} -> {sources["linux-development"]["version"]}\n"
+            f"discord-ptb: {old_versions["linux-ptb"]["version"]} -> {sources["linux-ptb"]["version"]}\n"
+            f"discord: {old_versions["linux-stable"]["version"]} -> {sources["linux-stable"]["version"]}\n"
+            f"pkgsCross.aarch64-darwin.discord-canary: {old_versions["osx-canary"]["version"]} -> {sources["osx-canary"]["version"]}\n"
+            f"pkgsCross.aarch64-darwin.discord-development: {old_versions["osx-development"]["version"]} -> {sources["osx-development"]["version"]}\n"
+            f"pkgsCross.aarch64-darwin.discord-ptb: {old_versions["osx-ptb"]["version"]} -> {sources["osx-ptb"]["version"]}\n"
+            f"pkgsCross.aarch64-darwin.discord: {old_versions["osx-stable"]["version"]} -> {sources["osx-stable"]["version"]}\n"
+        )
+    }]
+
+    print(json.dumps(commitInfo))
+
 
 if __name__ == "__main__":
     main()
diff --git a/pkgs/applications/networking/instant-messengers/discord/wrapper.nix b/pkgs/applications/networking/instant-messengers/discord/wrapper.nix
index 455ee20d4ec7..5184722f636d 100644
--- a/pkgs/applications/networking/instant-messengers/discord/wrapper.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/wrapper.nix
@@ -140,7 +140,10 @@ let
     inherit disableBreakingUpdates stageModules;
     # Exposed so reviewers can inspect which distro modules are pinned
     inherit source moduleVersions;
-    updateScript = ./update.py;
+    updateScript = {
+      command = ./update.py;
+      supportedFeatures = [ "commit" ];
+    };
 
     unwrappedDiscord = finalUnwrapped;
 
