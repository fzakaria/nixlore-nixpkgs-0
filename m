From: "spoopr" <spoopr@nootr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpa_supplicant: fix -I with multiple interfaces
Date: Sat, 05 Dec 2026 07:44:53 +0000
Message-ID: <597834.patch.9ee233ce461e@nixpkgs.nixlore.dev>
In-Reply-To: <597834@nixpkgs.nixlore.dev>
References: <597834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597834/commits/9ee233ce461e963e03046be3ff5c36911da4d580
X-GitHub-Login: spoopr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `multiple-configs.patch` modifies wpa_supplicants handling of
`confanother` (paths passed with the `-I` flag) by changing the
per-interface struct attribute from a single object to an array.

the patch tracked at which index to insert a given path from `-I` with
`conf_count`, but the patch does not reset this counter when defining
additional interfaces with `-N`. thus, a second interface could have its
`confanother` paths start at indice 1 or greater in the array,
essentially getting ignored since the patch stops loading `confanother`
once it hits a `NULL`.

in short, setting `conf_count = 0;` for a `-N` flag solves the whole
issue.
---
 pkgs/by-name/wp/wpa_supplicant/multiple-configs.patch | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/wp/wpa_supplicant/multiple-configs.patch b/pkgs/by-name/wp/wpa_supplicant/multiple-configs.patch
index a4efd44652f7..6197275828ba 100644
--- a/pkgs/by-name/wp/wpa_supplicant/multiple-configs.patch
+++ b/pkgs/by-name/wp/wpa_supplicant/multiple-configs.patch
@@ -63,6 +63,14 @@ index 4874bcf11..418a7c29b 100644
  			break;
  		case 'K':
  			params.wpa_debug_show_keys++;
+@@ -335,6 +344,7 @@ int main(int argc, char *argv[])
+ 			break;
+ #endif /* CONFIG_MATCH_IFACE */
+ 		case 'N':
++			conf_count = 0;
+ 			iface_count++;
+ 			iface = os_realloc_array(ifaces, iface_count,
+ 						 sizeof(struct wpa_interface));
 diff --git a/wpa_supplicant/wpa_supplicant.c b/wpa_supplicant/wpa_supplicant.c
 index d872c1e31..dc2a998be 100644
 --- a/wpa_supplicant/wpa_supplicant.c
