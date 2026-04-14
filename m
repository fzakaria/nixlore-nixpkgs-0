From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] bookstack: 25.11.6 -> 25.12.3
Date: Tue, 14 Apr 2026 09:43:24 +0000
Message-ID: <486210.c4242911194@nixpkgs.nixlore.dev>
In-Reply-To: <486210@nixpkgs.nixlore.dev>
References: <486210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486210#issuecomment-4242911194
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke the setup unit:
The tests is also broken by this change.
```
vm-test-run-bookstack> bookstackMysql # [   20.932489] j8n5djyq8vwfkqnnc6vab8w15kwjc0ya-bookstack-maintenance.sh[1064]: Warning: require(/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php): Failed to open stream: No such file or directory in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan on line 18
vm-test-run-bookstack> bookstackMysql # [   20.938990] j8n5djyq8vwfkqnnc6vab8w15kwjc0ya-bookstack-maintenance.sh[1064]: Fatal error: Uncaught Error: Failed opening required '/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php' (include_path='.:/nix/store/r4y93jslxf11pyhnbph9v12sa1x5xi75-php-8.3.30/lib/php') in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan:18
vm-test-run-bookstack> bookstackMysql # [   20.946828] j8n5djyq8vwfkqnnc6vab8w15kwjc0ya-bookstack-maintenance.sh[1064]: Stack trace:
vm-test-run-bookstack> bookstackMysql # [   20.949124] j8n5djyq8vwfkqnnc6vab8w15kwjc0ya-bookstack-maintenance.sh[1064]: #0 {main}
vm-test-run-bookstack> bookstackMysql # [   20.951572] j8n5djyq8vwfkqnnc6vab8w15kwjc0ya-bookstack-maintenance.sh[1064]:   thrown in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan on line 18
```

Downgrading to 25.11.6 solves the issue for me.
