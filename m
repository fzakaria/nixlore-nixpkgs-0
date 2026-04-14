From: "simplexforce" <simplexforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-media-driver: `Bus error (core dumped)` on Intel Arc B580 (Battlemage)
Date: Tue, 14 Apr 2026 08:12:18 +0000
Message-ID: <506234.c4242268020@nixpkgs.nixlore.dev>
In-Reply-To: <506234@nixpkgs.nixlore.dev>
References: <506234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506234#issuecomment-4242268020
X-GitHub-Login: simplexforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initial `iHD_drv_video.so has no function __vaDriverInit_1_0` issue was likely caused by a version mismatch between `libva/libva-utils` and `intel-media-driver`.

When switching to the unstable channel for `intel-media-driver`, you should also switch `libva` and `libva-utils` to the same unstable channel.

The actual problem is the `Bus error (core dumped) vainfo` – this occurs on both `nixos-25.11` and `nixos-unstable` when `libva/libva-utils` and `intel-media-driver` versions are correctly matched.
