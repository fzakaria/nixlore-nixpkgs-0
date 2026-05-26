From: "spacewulf" <spacewulf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: Crashes and No preview
Date: Tue, 26 May 2026 15:35:39 +0000
Message-ID: <513195.c4545696719@nixpkgs.nixlore.dev>
In-Reply-To: <513195@nixpkgs.nixlore.dev>
References: <513195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4545696719
X-GitHub-Login: spacewulf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a common issue with nVidia cards. I've fixed it with a simple symlinkJoin. This snippet can be put inline into environment.systemPackages, or you can put it in a let...in block to then reference it with something like `orca-slicer-fix`
```nix
(pkgs.symlinkJoin {
    name = "orca-slicer";
    paths = [
        pkgs.orca-slicer
    ];
    buildInputs = [
        pkgs.makeWrapper
    ];
    postBuild = ''
        wrapProgram $out/bin/orca-slicer \
        --prefix __EGL_VENDOR_LIBRARY_FILENAMES : ${pkgs.mesa}/share/glvnd/egl_vendor.d/50_mesa.json \
    '';
})
```

I should note: this is a fix for the preview not loading--I haven't had issues with a crash on opening a hamburger menu, but maybe see what happens after applying that.
