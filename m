From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: 10.2p1 -> 10.3p1; update to latest gssapi patch
Date: Mon, 06 Apr 2026 04:11:20 +0000
Message-ID: <507169.c4190251325@nixpkgs.nixlore.dev>
In-Reply-To: <507169@nixpkgs.nixlore.dev>
References: <507169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507169#issuecomment-4190251325
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the security content is relatively minor. May be backportable?

Except:

```
Potentially-incompatible changes
--------------------------------

 * [ssh(1)](https://man.openbsd.org/ssh.1), [sshd(8)](https://man.openbsd.org/sshd.8): remove bug compatibility for implementations
   that don't support rekeying. If such an implementation tries to
   interoperate with OpenSSH, it will now eventually fail when the
   transport needs rekeying.
```
