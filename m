From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs-client: add dns_resolver entry to request-key.conf
Date: Tue, 28 Oct 2025 15:10:48 +0000
Message-ID: <455207.c3456990725@nixpkgs.nixlore.dev>
In-Reply-To: <455207@nixpkgs.nixlore.dev>
References: <455207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455207#issuecomment-3456990725
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `request-key.d` works just fine now. We could do that. In any case, this should be default in NixOS once the NFS client is active. It makes NFS4 much more user-friendly (debugging the errors and finding this entry took me some time).
  
Then I would suggest moving the existing `id_resolver` entry also to `request-key.d`.
The problem here is that `request-key.conf` is a general kernel facility. It is not NFS specific.
Looking a Red Hat default file, it also contains CIFS related entries and some debug facilities:
I do not know what other kernel facilities use the `key.dns_resolver`.

```
create  dns_resolver *          *               /sbin/key.dns_resolver %k
create  user    debug:*         negate          /bin/keyctl negate %k 30 %S
create  user    debug:*         rejected        /bin/keyctl reject %k 30 %c %S
create  user    debug:*         expired         /bin/keyctl reject %k 30 %c %S
create  user    debug:*         revoked         /bin/keyctl reject %k 30 %c %S
create  user    debug:loop:*    *               |/bin/cat
create  user    debug:*         *               /usr/share/keyutils/request-key-debug.sh %k %d %c %S
create  cifs.spnego     *       *               /usr/sbin/cifs.upcall -c %k
create  dns_resolver    *       *               /usr/sbin/cifs.upcall %k
negate  *       *               *               /bin/keyctl negate %k 30 %S
```
