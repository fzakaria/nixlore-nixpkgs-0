From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlogi: 0.6.25 -> 0.9.0
Date: Tue, 10 Nov 2026 07:57:25 +0000
Message-ID: <583471.c6762126878@nixpkgs.nixlore.dev>
In-Reply-To: <583471@nixpkgs.nixlore.dev>
References: <583471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583471#issuecomment-6762126878
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `sandboxProfile` should look like this:

```nix
  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
    ; Hook tests create CoreGraphics events; activity tests subscribe to powerd.
    (allow mach-lookup
      (global-name "com.apple.windowserver.active")
      (global-name "com.apple.PowerManagement.control"))

    ; Keyboard-layout tests read the layouts shipped with macOS.
    (allow file-read* (subpath "/System/Library/Keyboard Layouts"))
  '';
```

Must have missed that last one, hopefully this time I got everything.
