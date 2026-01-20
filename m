From: "mateowoetam" <mateowoetam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rpp-opencl: is broken, fails to build.
Date: Tue, 20 Jan 2026 16:52:51 +0000
Message-ID: <481463.c3773929562@nixpkgs.nixlore.dev>
In-Reply-To: <481463@nixpkgs.nixlore.dev>
References: <481463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481463#issuecomment-3773929562
X-GitHub-Login: mateowoetam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently I have this set up:

```
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        rocmPackages.clr.icd # OpenCL?
        rocmPackages.clr
        rocmPackages.rpp-cpu
        #rocmPackages.rpp-opencl # currently broken
        libva # VA-API
      ];
      extraPackages32 = [ ];
    };
    amdgpu = {
      initrd.enable = true;
      opencl.enable = true;
    };
  };
```

and when I run the server with the C2ME mod I get this:

[latest.log](https://github.com/user-attachments/files/24742893/latest.log)
