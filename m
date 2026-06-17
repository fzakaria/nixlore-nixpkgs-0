From: "papalouf" <papalouf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anytype : not deploy correctly on NixOS 25.11 (no menu entry, duplicate dock with whatsapp-electron)
Date: Wed, 17 Jun 2026 21:04:07 +0000
Message-ID: <518769.c4735425337@nixpkgs.nixlore.dev>
In-Reply-To: <518769@nixpkgs.nixlore.dev>
References: <518769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518769#issuecomment-4735425337
X-GitHub-Login: papalouf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, 

After issue #532530 resolved, I've been able to install Anytype to retest and check if this issue still occuring and yes , still no menu entry. 
(I upgraded to nixOS 26.05 in the mean time, not sure if that have impacts)

```
[lepapalouf@Haro-004:~]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12, NixOS, 26.05 (Yarara), 26.05.1947.a0374025a863`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05, nixos-hardware, nixos-small-26.05-small, unstable, unstable-small"`
 - nixpkgs: `/nix/store/rdqvmws9k0ia6h2v27csqmcs0pb3alrj-nixos-26.05/nixos`
```

```
[lepapalouf@Haro-004:~]$ printf '%s/.local/share/applications/:%s:\0' "$HOME" "$XDG_DATA_DIRS" | while IFS=: read -d: -r dir; do find $dir -name anytype.desktop -exec ls -l {} \; ; done
-rw-r--r-- 1 lepapalouf users 371 23 avril 22:14 /home/lepapalouf/.local/share/applications/anytype.desktop
find: ‘/home/lepapalouf/.nix-profile/share’: Aucun fichier ou dossier de ce nom
find: ‘/nix/profile/share’: Aucun fichier ou dossier de ce nom
find: ‘/home/lepapalouf/.local/state/nix/profile/share’: Aucun fichier ou dossier de ce nom
find: ‘/etc/profiles/per-user/lepapalouf/share’: Aucun fichier ou dossier de ce nom
find: ‘/nix/var/nix/profiles/default/share’: Aucun fichier ou dossier de ce nom
lrwxrwxrwx 1 root root 93  1 janv.  1970 /run/current-system/sw/share/applications/anytype.desktop -> /nix/store/ridgmfzz78hfkc0nfvapsldsca7mn8jj-anytype-0.55.5/share/applications/anytype.desktop
```
