From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rpp-opencl: is broken, fails to build.
Date: Tue, 20 Jan 2026 17:03:51 +0000
Message-ID: <481463.c3773984762@nixpkgs.nixlore.dev>
In-Reply-To: <481463@nixpkgs.nixlore.dev>
References: <481463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481463#issuecomment-3773984762
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it's looking in hardcoded FHS paths:

```
uppressed: java.lang.UnsatisfiedLinkError: Failed to dynamically load library: /usr/lib64/libOpenCL.so.1(error = /usr/lib64/libOpenCL.so.1: cannot open shared object file: No such file or directory)
```

No amount of adding things to hardware.graphics.extraPackages will help here, and rpp is definitely not related to your issue.

The launcher you're using needs OpenCL libs added to its FHS env. For example, for prismlauncher that would mean adding OpenCL libs here:

https://github.com/NixOS/nixpkgs/blob/d9b0300afee27b0cf8d36f3e1568c65b20b2b03f/pkgs/by-name/pr/prismlauncher/package.nix#L78-L105
