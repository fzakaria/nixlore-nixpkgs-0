From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bookstack: activation script error
Date: Wed, 15 Apr 2026 12:23:06 +0000
Message-ID: <510285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510285
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

on system update bookstack activation script failed after update

warning: the following units failed: bookstack-setup.service
Error:
   0: Activation (test) failed
   1: Activating configuration (exit status Exited(4))

### Steps to reproduce

Update nixpkgs. Run rebuild

### Expected behaviour

Working

### Screenshots

_No response_

### Relevant log output

```console
>   $ journalctl -u bookstack-setup.service -n 100

-- Boot e7839a91e56c4f4bafd64edab8109a98 --
Apr 15 14:53:37 nixosHome systemd[1]: Starting bookstack-setup.service...
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8576]: Warning: require(/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php): Failed to open stream: No such file or directory in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan on line 18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8576]: Fatal error: Uncaught Error: Failed opening required '/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php' (include_path='.:/nix/store/r4y93jslxf11pyhnbph9v12sa1x5xi75-php-8.3.30/lib/php') in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan:18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8576]: Stack trace:
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8576]: #0 {main}
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8576]:   thrown in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan on line 18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8608]: rm: cannot remove '/var/lib/bookstack/cache/*.php': No such file or directory
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8609]: Warning: require(/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php): Failed to open stream: No such file or directory in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan on line 18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8609]: Fatal error: Uncaught Error: Failed opening required '/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php' (include_path='.:/nix/store/r4y93jslxf11pyhnbph9v12sa1x5xi75-php-8.3.30/lib/php') in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan:18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8609]: Stack trace:
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8609]: #0 {main}
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8609]:   thrown in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan on line 18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8610]: Warning: require(/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php): Failed to open stream: No such file or directory in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan on line 18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8610]: Fatal error: Uncaught Error: Failed opening required '/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php' (include_path='.:/nix/store/r4y93jslxf11pyhnbph9v12sa1x5xi75-php-8.3.30/lib/php') in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan:18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8610]: Stack trace:
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8610]: #0 {main}

Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8610]:   thrown in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan on line 18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8612]: Warning: require(/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php): Failed to open stream: No such file or directory in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan on line 18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8612]: Fatal error: Uncaught Error: Failed opening required '/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php' (include_path='.:/nix/store/r4y93jslxf11pyhnbph9v12sa1x5xi75-php-8.3.30/lib/php') in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan:18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8612]: Stack trace:
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8612]: #0 {main}
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8612]:   thrown in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan on line 18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8613]: Warning: require(/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php): Failed to open stream: No such file or directory in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan on line 18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8613]: Fatal error: Uncaught Error: Failed opening required '/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php' (include_path='.:/nix/store/r4y93jslxf11pyhnbph9v12sa1x5xi75-php-8.3.30/lib/php') in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan:18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8613]: Stack trace:
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8613]: #0 {main}
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8613]:   thrown in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan on line 18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8614]: Warning: require(/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php): Failed to open stream: No such file or directory in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan on line 18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8614]: Fatal error: Uncaught Error: Failed opening required '/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php' (include_path='.:/nix/store/r4y93jslxf11pyhnbph9v12sa1x5xi75-php-8.3.30/lib/php') in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan:18
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8614]: Stack trace:
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8614]: #0 {main}
Apr 15 14:53:37 nixosHome z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh[8614]:   thrown in /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/artisan on line 18
Apr 15 14:53:37 nixosHome systemd[1]: bookstack-setup.service: Main process exited, code=exited, status=255/EXCEPTION
Apr 15 14:53:37 nixosHome systemd[1]: bookstack-setup.service: Failed with result 'exit-code'.
Apr 15 14:53:37 nixosHome systemd[1]: Failed to start bookstack-setup.service.
Apr 15 14:53:37 nixosHome systemd[1]: bookstack-setup.service: Consumed 132ms CPU time, 28.7M memory peak, 37.8M read from disk.




>   $ nixSearch bookstack
 /nix/store/0km0n5hr13s95a29dps2lyh0lbkvpz3q-10-bookstack.conf.drv
 /nix/store/3kjbfka8kq2g0msmwa30d2nmzvqwns3k-bookstack-maintenance.sh.drv
 /nix/store/4k0b8x83cny1zbdnniwy4wsi8ggx0231-bookstack-maintenance.sh
󰡯 /nix/store/5fl0bax9vk70ij225ap1cb64qh5l1kfn-X-Restart-Triggers-bookstack-setup
 /nix/store/9q8fbdb1zhn7k9hi17rhl4q4g5li678l-bookstack-composer-vendor-25.11.6
 /nix/store/46qd366zs3vdh497s75k219r9jq2fdiy-unit-phpfpm-bookstack.service
 /nix/store/53mk47gldv23vikl5f7icbgmn74zi212-unit-phpfpm-bookstack.service
󱁻 /nix/store/483vpnah84mmx75a7gphi4xc1xjjvlig-phpfpm-bookstack.conf
 /nix/store/a9xxh9k5pndf89qxr6gpaqyl7ci5shpj-X-Restart-Triggers-bookstack-setup.drv
 /nix/store/bnncx4f43x3086w8l1cacjgz0rp5z65m-bookstack-25.12.3.drv
 /nix/store/cjgsv4wiybi9sm10lhszrc2klz8gny6x-unit-bookstack-setup.service.drv
 /nix/store/dcjq8vyhnd5s7mmpd5380idwhvpqpga7-bookstack-25.11.6.drv
 /nix/store/fi3qdq7jjlfmj0vpfbrn4q28p4120dxp-unit-phpfpm-bookstack.service.drv
 /nix/store/gnk350fmi4xv9p55rx28qc46sw4v4jmw-unit-bookstack-setup.service
 /nix/store/jr3m3b4karlfrng1m8cj6rfqmx29k9av-X-Restart-Triggers-bookstack-setup.drv
 /nix/store/l9qqswqrm4mxqkcsnm5m3yd6zjqrgyn8-phpfpm-bookstack.conf.drv
 /nix/store/m38rrcwhgiydlsqb6lpy1lri9pf0ijsn-unit-phpfpm-bookstack.service.drv
󰡯 /nix/store/m98cssi30fmk0r4m19ad2ihlcb8whsyk-X-Restart-Triggers-bookstack-setup
 /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3
 /nix/store/nkpp5lyqlvcxzs54r8790spagdhx7l8r-unit-bookstack-setup.service
 /nix/store/nwi1bxm8i341r5hgnp9r4hlcxfj0mzny-bookstack-maintenance.sh.drv
 /nix/store/sb9hsnpq96ni2yfnmgc4ln35jmdiqa46-bookstack-composer-vendor-25.11.6.drv
 /nix/store/snr7bwsklwzriqj83qwy4xk791f8s7ja-bookstack-composer-vendor-25.12.3.drv
 /nix/store/w17vsf5gr3v7zmm0g374ijj8p2c8piq7-10-bookstack.conf
 /nix/store/x80qzanxnbl0nm289lvfvn87g6p7lfzw-bookstack-25.11.6
 /nix/store/z1srhh89gvmg9abc0qi3nn6d9axzx54r-unit-bookstack-setup.service.drv
 /nix/store/z500jgd4y2ydw3hsdlp991abiandyawq-bookstack-maintenance.sh


>   $ nix run nixpkgs#bookstack
error: unable to execute '/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/bin/bookstack': No such file or directory

>   $ ls /nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php
"/nix/store/n7149f3cbwq7wkzs5zycv299vsx0k1x7-bookstack-25.12.3/vendor/autoload.php": No such file or directory (os error 2)


my current configuration of bookstack

{ config, pkgs, ... }:

{
  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
    replication.masterPort = 3306;
    settings.mysqld.character-set-server = "utf8mb4";
    ensureDatabases = [ "bookstack" ];
    ensureUsers = [{ name = "bookstack"; ensurePermissions = { "bookstack.*" = "ALL PRIVILEGES"; }; }];
  };
  
  services.bookstack = {
    enable = true;
    user = "bookstack";
    group = "nginx";
    hostname = "http://127.0.0.1:17849";
    maxUploadSize = "5G";
    settings = {
      APP_KEY_FILE = config.age.secrets.bookStackSecret.path;
      APP_URL = "http://127.0.0.1:17849";
      APP_ENV = "production";
      APP_DEFAULT_DARK_MODE = true;
      DB_HOST = "localhost";
      DB_PORT = 3306;
      DB_USERNAME = "bookstack";
      DB_DATABASE = "bookstack";
      DB_SOCKET = "/run/mysqld/mysqld.sock";
    };
    
    nginx = {
      listen = [ { addr = "127.0.0.1"; port = 17849; ssl = false; } ];
      sslCertificate = "";
    };
    
  };


}
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.81, NixOS, 25.11 (Xantusia), 25.11.20260413.7e495b7`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.4`
- nixpkgs: `/nix/store/74cc2id747d3rgf9hg4d6ip1xqf6p88h-source`

### Notify maintainers

@ymarkus @savyajha 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510285
