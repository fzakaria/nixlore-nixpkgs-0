From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_cudatoolkit_12.9_=E2=86=92_13.4?=
Date: Mon, 14 Sep 2026 09:51:14 +0000
Message-ID: <562776.c5662138287@nixpkgs.nixlore.dev>
In-Reply-To: <562776@nixpkgs.nixlore.dev>
References: <562776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562776#issuecomment-5662138287
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!
That's definitely planned ([and has been for a while](https://github.com/NixOS/nixpkgs/pull/488766)), but it was blocked by a few things.
I need to re-evaluate this. In the meantime, feel free to override the default version using an overlay:
```
final: prev: {
  cudaPackages = prev.lib.recurseIntoAttrs prev.cudaPackages_13_4;
}
```
