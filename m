From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sun, 10 Aug 2025 21:48:39 +0000
Message-ID: <431820.c3172915051@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3172915051
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, stub libraries are mandatory. If you build libfoo statically you'll get `libfoo.a`. If you build shared you get both `libfoo.dll` and `libfoo.dll.a`. The appropriate `.a` file is linked into an executable or calling DLL. Static libraries work more or less how they do on Unix. The stub library (`.dll.a`) has implementations of each exported symbol that will open the DLL and invoke the binary code inside of it. This is because Windows executables and DLL files must have no undefined symbols, so the stub file gives you that internal definition with the dynamic, external code flexibility. 

The location of the DLL file at build time is irrelevant, as it is not used at all. Only the stub file is used to link.
