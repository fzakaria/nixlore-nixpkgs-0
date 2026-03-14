From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: 1.18.1 -> 1.19.2, fix 2 CVEs
Date: Sat, 14 Mar 2026 11:07:22 +0000
Message-ID: <499542.c4060291762@nixpkgs.nixlore.dev>
In-Reply-To: <499542@nixpkgs.nixlore.dev>
References: <499542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499542#issuecomment-4060291762
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tanyesil thanks for your research, I also discovered this and reported to upstream in https://github.com/cryptomator/fuse-nio-adapter/issues/222.

I agree ideally it shouldn't look at absolute paths.

Do you think we were passing fuse correctly before? ~~I don't see immediate issues when removing fuse, how can we test it?~~
Removing `fuse3` gives an error when unlocking the vault, as expected:
```console
java.lang.UnsatisfiedLinkError: no fuse3 in java.library.path: /nix/store/75xbnj2679mg2871vdb0w54ahd95n48l-cups-2.4.16-lib/lib:/nix/store/zjarzxjwirqym8wasmzgvqjvvp3bbwr9-cairo-1.18.4/lib:/nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib:/nix/store/q43d6pbb9qxyhj6hq4id5mdg6gfrz6gv-gtk+3-3.24.51/lib:/nix/store/8x2msxrm9yb8ycz9pi1pi8wz5zs9gy64-ffmpeg-8.0.1-lib/lib:/nix/store/ffyhiqisq7mzn5g5x5n556njq2h8kp0z-libayatana-appindicator-0.5.92/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
```
