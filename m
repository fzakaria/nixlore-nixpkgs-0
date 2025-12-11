From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Thu, 11 Dec 2025 21:16:04 +0000
Message-ID: <469788.rc2612100257@nixpkgs.nixlore.dev>
In-Reply-To: <469788.rc2610636134@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev> <469788.rc2610636134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#discussion_r2612100257
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/single-node.nix b/nixos/tests/rancher/single-node.nix

That's weird, I ran it for all current packages and re-ran it once more just now, and it works fine for me. Though I do remember having a problem at some point when I ran too many tests at once and /run/user/1000 filled up, could something similar be happening on your end?

Maybe it also just takes a while after the killall for everything to fully shutdown, could you test if this would fix it?
```diff
diff --git a/nixos/tests/rancher/single-node.nix b/nixos/tests/rancher/single-node.nix
index 2eb00570e435..cd2db2510911 100644
--- a/nixos/tests/rancher/single-node.nix
+++ b/nixos/tests/rancher/single-node.nix
@@ -105,7 +105,7 @@ in
 
           # Check that killall cleaned up properly
           machine.fail("systemctl is-active ${serviceName}.service")
-          machine.fail("systemctl list-units | grep containerd")
+          machine.fail("systemctl list-units | grep containerd | grep running")
           machine.fail("ip link show | awk -F': ' '{print $2}' | grep -e flannel -e cni0")
           machine.fail("ip netns show | grep cni-")
     '';
```
