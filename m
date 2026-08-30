From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Sun, 30 Aug 2026 23:19:31 +0000
Message-ID: <504200.c5471886326@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#issuecomment-5471886326
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the pgp plugin is not showing for me.  I went digging on the server and found broken symlink,

```
root@server ~# systemctl cat bulwark|grep ADMIN_CONFIG_DIR
Environment="ADMIN_CONFIG_DIR=/nix/store/1kawy1g2b8b91ajw15i44p3hlha6yjjm-bulwark-admin-config-dir"

root@server ~# ls -la /nix/store/1kawy1g2b8b91ajw15i44p3hlha6yjjm-bulwark-admin-config-dir/plugins/pgp-true-end-to-end.js 
lrwxrwxrwx 2 root root 93 Jan  1  1970 /nix/store/1kawy1g2b8b91ajw15i44p3hlha6yjjm-bulwark-admin-config-dir/plugins/pgp-true-end-to-end.js -> /nix/store/dvbm89a0a0z0slgvg6iav1diw04jgag2-bulwark-plugin-pgp-true-end-to-end-2.0.0/index.js

root@server ~# ls -la /nix/store/dvbm89a0a0z0slgvg6iav1diw04jgag2-bulwark-plugin-pgp-true-end-to-end-2.0.0/index.js
ls: cannot access '/nix/store/dvbm89a0a0z0slgvg6iav1diw04jgag2-bulwark-plugin-pgp-true-end-to-end-2.0.0/index.js': No such file or directory
```
@Cameo007 Please can you check the plugin.
