From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome complains that its SUID sandbox isn't configured correctly
Date: Tue, 16 Jun 2020 05:09:15 +0000
Message-ID: <89599.c644534115@nixpkgs.nixlore.dev>
In-Reply-To: <89599@nixpkgs.nixlore.dev>
References: <89599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89599#issuecomment-644534115
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<https://chromium.googlesource.com/chromium/src.git/+/master/docs/linux/suid_sandbox.md> mentions an environment variable `CHROME_DEVEL_SANDBOX` to set the path of the SUID sandbox executable, but Chrome doesn't seem to respect this on NixOS:
```
$ CHROME_DEVEL_SANDBOX=/run/wrappers/bin/__chromium-suid-sandbox google-chrome-stable
[18651:18651:0616/050443.108412:FATAL:setuid_sandbox_host.cc(158)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/pd6zf53b5150pk2qlvf15a7ddwxv2mgy-google-chrome-83.0.4103.61/share/google/chrome/chrome-sandbox is owned by root and has mode 4755.
[1]    18651 trace trap (core dumped)  CHROME_DEVEL_SANDBOX=/run/wrappers/bin/__chromium-suid-sandbox 
[0616/050443.509148:ERROR:nacl_helper_linux.cc(308)] NaCl helper process running without a sandbox!                                                                                                                 
Most likely you need to configure your SUID sandbox correctly
```
