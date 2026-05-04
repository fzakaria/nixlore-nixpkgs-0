From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.kernels.*: `.override { version = ...; }` does not work
Date: Mon, 04 May 2026 02:04:33 +0000
Message-ID: <516301.c4367787358@nixpkgs.nixlore.dev>
In-Reply-To: <516301@nixpkgs.nixlore.dev>
References: <516301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516301#issuecomment-4367787358
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, figured it out

```
            baseKernel.override (originalArgs: {
              argsOverride = {
                version = "${baseKernel.version}-rt";
                modDirVersion = baseKernel.modDirVersion or baseKernel.version;
              };
              structuredExtraConfig = with lib.kernel; {
                EXPERT = yes;
                PREEMPT_RT = yes;
                # Incompatible with PREEMPT_RT
                DRM_I915_GVT = lib.mkForce unset;
                DRM_I915_GVT_KVMGT = lib.mkForce unset;
              };
            });
```

That being said, this should probably be better documented. It took me ~40 minutes to figure this out.
