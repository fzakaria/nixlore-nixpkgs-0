From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/rancher: use yaml 1.2 for manifests
Date: Wed, 12 Aug 2026 19:17:22 +0000
Message-ID: <552022.patch.75fe3e04a5fe@nixpkgs.nixlore.dev>
In-Reply-To: <552022@nixpkgs.nixlore.dev>
References: <552022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552022/commits/75fe3e04a5fe5e53cd83a0a45fd84e93cc7c538a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/547212, a YAML directive
(`%YAML 1.1`) is added to the top of the document. See
https://yaml.org/spec/1.1/#id895631. This lets the k3s YAML parser fail
with `did not find expected <document start>`.

This affects only k3s manifests as rke2 manifests use JSON format.

(cherry picked from commit 24720865f562c4b839e246c1e78df97e157afe96)
---
 nixos/modules/services/cluster/rancher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
index a1b59366fabd..c8c09a0b6685 100644
--- a/nixos/modules/services/cluster/rancher/default.nix
+++ b/nixos/modules/services/cluster/rancher/default.nix
@@ -29,7 +29,7 @@ let
       containerdConfigTemplateFile = "/var/lib/rancher/${name}/agent/etc/containerd/config.toml.tmpl";
       staticContentChartDir = "/var/lib/rancher/${name}/server/static/charts";
 
-      manifestFormat = if jsonManifests then pkgs.formats.json { } else pkgs.formats.yaml { };
+      manifestFormat = if jsonManifests then pkgs.formats.json { } else pkgs.formats.yaml_1_2 { };
       # Manifests need a valid suffix to be respected
       mkManifestTarget =
         name:
