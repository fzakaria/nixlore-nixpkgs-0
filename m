From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: 2.5.2 -> 2.5.3
Date: Tue, 02 Sep 2025 20:07:31 +0000
Message-ID: <428996.c3246636652@nixpkgs.nixlore.dev>
In-Reply-To: <428996@nixpkgs.nixlore.dev>
References: <428996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428996#issuecomment-3246636652
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://github.com/NixOS/nixpkgs/pull/428996/checks?check_run_id=49057117890 the failure is in `libLAS` on `x86_64-linux`:

```
spatialite.c:9148:19: warning: '%s' directive argument is null [-Wformat-overflow=]
 9148 |     spatialite_e ("RebuildGeometryTriggers() error: \"%s\"\n", errMsg);
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```

`libLAS` seems to be fine on `master`: https://hydra.nixos.org/job/nixpkgs/trunk/libLAS.x86_64-linux 

Let's switch to `draft` for now.
