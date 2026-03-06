From: "ambiso" <ambiso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: fix virt-secret-init-encryption
Date: Fri, 06 Mar 2026 09:48:03 +0000
Message-ID: <496839.c4010705216@nixpkgs.nixlore.dev>
In-Reply-To: <496839@nixpkgs.nixlore.dev>
References: <496839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496839#issuecomment-4010705216
X-GitHub-Login: ambiso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, I can do that in another PR.

To be clear I have no sway in the matter and don't know how these things are usually done in nixpkgs. I only know that there's fairly strict rules around commits in nixpkgs.

The added test could be something like:

```python
      with subtest("check if secret-init-encryption-service succeeded"):
        virthost.require_unit_state("virt-secret-init-encryption.service", "inactive")
```

in the `testScript` in `nixos/tests/libvirtd.nix`
