From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsi686Linux.openldap: test checks won't let it compile on x86_64
Date: Thu, 28 May 2026 21:37:47 +0000
Message-ID: <514113.c4568559822@nixpkgs.nixlore.dev>
In-Reply-To: <514113@nixpkgs.nixlore.dev>
References: <514113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514113#issuecomment-4568559822
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, after a bunch more testing, I can say that now I'm just confused.

For comparison, I tried compiling the faulty commits in the following qemu VMs. Both VMs were running with virt-manager on my NixOS machine.

- Fedora 32 (x86_64), with OpenLDAP configured for i686 with `./configure host=i686-linux`
- Void Linux 20250202 (i686)[^1]

The Fedora one passed the relevant test, so I tried Void Linux. Void Linux failed the relevant test, but then I increased the sleep times of the test (see https://github.com/NixOS/nixpkgs/pull/513765) from 7 seconds to 60 seconds. Test passed.

This made me think it truly *was* a timing issue, so I tried compiling on NixOS (again, same machine), but this time setting the sleep time to *120 seconds* up from the normal 7. The test still fails.

So either there's an issue with my machine not present during virtualization, or it's an issue that only appears/appears significantly more often on NixOS, and it also begs the question of whether this is an issue with the test or with OpenLDAP. I guess the next logical step is to try a NixOS VM?

[^1]: You know there are surprisingly few big Linux distros still providing i686 downloads.
