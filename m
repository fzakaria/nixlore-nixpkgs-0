From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender 5.1.0: segfault on startup due to LLVM version mismatch (LLVM 19 via OSL + LLVM 21)
Date: Tue, 14 Apr 2026 17:20:44 +0000
Message-ID: <508671.c4245840691@nixpkgs.nixlore.dev>
In-Reply-To: <508671@nixpkgs.nixlore.dev>
References: <508671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508671#issuecomment-4245840691
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@daef I have the same problem, but worse, cause I am using unstable rocm/mesa, which make my amd gpu finally usable, and I also figured it's probably the llvm mismatch.. in my case I have llvm 22 though, which makes it seemingly impossble to fix.. cause openshadinglanguage doesn't build with llvm 22, but it did with 21, so feel free to try this out and if you do tell me how it went :p

this is my specific configuration, which did build, but not fix blender as there was llvm 21 and 22
```
(blender = unstable.pkgsRocm.blender.override {
  python313Packages = super.python313Packages.overrideScope (
    final: prev: {
      openshadinglanguage = unstable.python313Packages.openshadinglanguage.override (prev: {
        llvmPackages_19 = unstable.llvmPackages_21;
      });
      openusd = unstable.python313Packages.openusd.override (prev: {
        openshadinglanguage = final.openshadinglanguage;
      });
    }
  );
})
```
