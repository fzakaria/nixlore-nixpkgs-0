From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rpp-opencl: is broken, fails to build.
Date: Tue, 20 Jan 2026 03:13:59 +0000
Message-ID: <481463.c3770829469@nixpkgs.nixlore.dev>
In-Reply-To: <481463@nixpkgs.nixlore.dev>
References: <481463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481463#issuecomment-3770829469
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly did you get told you need?

`rpp-opencl` is an OpenCL backed version of `rpp` which mostly does image recogition stuff iirc, and I wouldn't expect it to be needed for this. That *uses* OpenCL, rather than providing OpenCL.

It would make more sense if they were suggesting you needed the ROCm OpenCL implementation which you can get with `hardware.amdgpu.opencl.enable = true;`, so try that if you haven't already.

I think this may still not work without changes to C2ME. NixOS uses non-standard locations for graphcs drivers (/run/opengl-driver) which includes OpenCL ICDs and if C2ME is looking in standard FHS locations for anything it will fail. If you get an error log out of C2ME with `hardware.amdgpu.opencl.enable` post it.
