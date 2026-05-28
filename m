From: "LukeCarrier" <LukeCarrier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox/wrapper: better way to disable update checks
Date: Thu, 28 May 2026 09:32:12 +0000
Message-ID: <524793.c4562620850@nixpkgs.nixlore.dev>
In-Reply-To: <524793@nixpkgs.nixlore.dev>
References: <524793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524793#issuecomment-4562620850
X-GitHub-Login: LukeCarrier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I think this change has broken installation of native messaging hosts, such as `firefoxpwa`:

```console
❯ nix log /nix/store/s84ma0gdbsk27lhvd6hbkprvibw891ld-firefoxpwa-2.18.2.drv
structuredAttrs is enabled
touch: cannot touch '/nix/store/s9w01m2aprzm7df5syxh3hkakcy0w7rp-firefoxpwa-2.18.2/lib/firefoxpwa/is-packaged-app': No such file or directory
```

Maybe because they appear to get linked into wrapped Firefox packages:

https://github.com/NixOS/nixpkgs/blob/97ae3d51bc94cebb7171637c5a3b4aae8eb505b3/pkgs/applications/networking/browsers/firefox/wrapper.nix#L519-L524

I'll try and debug this in more detail later.
