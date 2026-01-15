From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking]: Deprecate the NixOS activation script
Date: Thu, 15 Jan 2026 07:09:15 +0000
Message-ID: <475305.c3753186712@nixpkgs.nixlore.dev>
In-Reply-To: <475305@nixpkgs.nixlore.dev>
References: <475305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475305#issuecomment-3753186712
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-init aims to have an interpreter-less initrd phase. Actual userspace will definitely depend on interpreters.

For the preparatory scripts, yes, having them in `ExecStartPre` is strongly preferred whenever possible. When not possible, the second option is to have a dedicated one-shot service.
Having many such one-shot services is not really an issue anyway, look e.g. at how things like acme work in nixpkgs. This is just using a service manager like it's intended, to manage services. We shouldn't create unnecessary services, but we also shouldn't optimise for a lower number of services at the cost of readability/maintainability/...

The example you linked to is a VM test, so I'd argue that it doesn't matter much in that case, and it's not worth to refactor the whole wpa-supplicant module just to have one less service in the VM test.
