From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd/nspawn: allow unit settings added since systemd 250
Date: Thu, 20 Aug 2026 09:15:43 +0000
Message-ID: <554638.patch.f1cb03195939@nixpkgs.nixlore.dev>
In-Reply-To: <554638@nixpkgs.nixlore.dev>
References: <554638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554638/commits/f1cb03195939d72f31a46e7ddbca7e28c15fe3e0
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd.nspawn.<name>.{exec,files,network}Config` reject any key that is
not named in the module's allowlists, so settings systemd itself accepts
fail at evaluation time. The allowlists match the parser table
`src/nspawn/nspawn-gperf.gperf` of the systemd version nixpkgs builds:

- `[Exec]`: `SuppressSync` (systemd 250), `PrivateUsersDelegate` (260),
  `RestrictAddressFamilies` (261)
- `[Files]`: `BindUserShell` (258)
- `[Network]`: `NamespacePath` (259)

`SuppressSync` takes a boolean, so it also gets an `assertValueOneOf`
like the other boolean keys in the same section.

Assisted-by: Claude:claude-opus-5
---
 nixos/modules/system/boot/systemd/nspawn.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/nspawn.nix b/nixos/modules/system/boot/systemd/nspawn.nix
index b57499a6b8e7..6ff4619b8c5c 100644
--- a/nixos/modules/system/boot/systemd/nspawn.nix
+++ b/nixos/modules/system/boot/systemd/nspawn.nix
@@ -55,10 +55,14 @@ let
       "LinkJournal"
       "Ephemeral"
       "AmbientCapability"
+      "SuppressSync"
+      "PrivateUsersDelegate"
+      "RestrictAddressFamilies"
     ])
     (assertValueOneOf "Boot" boolValues)
     (assertValueOneOf "ProcessTwo" boolValues)
     (assertValueOneOf "NotifyReady" boolValues)
+    (assertValueOneOf "SuppressSync" boolValues)
   ];
 
   checkFiles = checkUnitConfig "Files" [
@@ -74,6 +78,7 @@ let
       "BindUser"
       "Inaccessible"
       "PrivateUsersOwnership"
+      "BindUserShell"
     ])
     (assertValueOneOf "ReadOnly" boolValues)
     (assertValueOneOf "Volatile" (boolValues ++ [ "state" ]))
@@ -97,6 +102,7 @@ let
       "Bridge"
       "Zone"
       "Port"
+      "NamespacePath"
     ])
     (assertValueOneOf "Private" boolValues)
     (assertValueOneOf "VirtualEthernet" boolValues)
