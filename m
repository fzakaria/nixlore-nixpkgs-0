From: "dcode" <dcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: split xdg files into their own outputs
Date: Thu, 13 Nov 2025 21:13:30 +0000
Message-ID: <461350.r3461712945@nixpkgs.nixlore.dev>
In-Reply-To: <461350@nixpkgs.nixlore.dev>
References: <461350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461350#pullrequestreview-3461712945
X-GitHub-Login: dcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think so. I don't run NixOS, but all the files are installed into the nix store by default. In home-manager, the default behavior is they get linked into the environment (i.e. as a systemd user service). The difference is, with this patch, I can override all the of the various service files. I tried without it, but then I get configuration conflicts.

Whether I override the files or not, they get installed into the nix store. Here's the find output (truncated for readability):

```shell
find /nix/store/syf466iq87anh9sv88jbm49l47qfj8xb-ghostty-1.2.3/ \
  -name app-com.mitchellh.ghostty.service -o \
  -name com.mitchellh.ghostty.metainfo.xml -o \
  -name  com.mitchellh.ghostty.desktop -o \
  -name com.mitchellh.ghostty.service
.../share/metainfo/com.mitchellh.ghostty.metainfo.xml
.../share/kio/servicemenus/com.mitchellh.ghostty.desktop
.../share/applications/com.mitchellh.ghostty.desktop
.../share/systemd/user/app-com.mitchellh.ghostty.service
.../share/dbus-1/services/com.mitchellh.ghostty.service
```
