From: "rafaelcga" <rafaelcga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 15 Apr 2026 12:28:25 +0000
Message-ID: <446307.c4251975203@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4251975203
X-GitHub-Login: rafaelcga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I am experiencing another bug related to `crowdsec.service` being incapable of loading due to it not having permissions to read `config.yaml`. The following is an `ls -la /etc/crowdsec` which is the current `config_dir` as per your module:

```
drwxr-x--- 12 62763 62763  4096 Apr 15 13:44 .
drwxr-xr-x 33 root  root   4096 Apr 15 13:44 ..
drwxr-x---  2 62763 62763  4096 Apr 15 13:44 acquis.d
drwxr-x---  2 62763 62763  4096 Mar 25 18:02 appsec-configs
drwxr-x---  2 62763 62763 12288 Apr  2 23:54 appsec-rules
drwxr-x---  2 62763 62763  4096 Mar 25 18:02 collections
lrwxrwxrwx  1 root  root     32 Apr 15 13:44 config.yaml -> /etc/static/crowdsec/config.yaml
lrwxrwxrwx  1 root  root     38 Apr 15 13:44 config.yaml.local -> /etc/static/crowdsec/config.yaml.local
drwxr-x---  2 62763 62763  4096 Mar 25 18:02 console
drwxr-x---  2 62763 62763  4096 Mar 25 18:02 contexts
drwxr-x---  5 62763 62763  4096 Mar 25 18:02 parsers
drwxr-x---  2 62763 62763  4096 Apr 15 13:14 plugins
drwxr-x---  4 62763 62763  4096 Mar 25 18:02 postoverflows
drwxr-x---  2 62763 62763  4096 Mar 25 18:02 scenarios
```

Due to your module creating the config files with `config.etc` you are essentially creating symlinks to the Nix store, which is owned by root and read-only, leading to `crowdsec-setup.service` failing (cannot `chown`) and `crowdsec.service` too.

Furthermore, you allow users to define the `config_dir` (as per the [config docs](https://docs.crowdsec.net/docs/configuration/crowdsec_configuration/#config_dir)) but write the files to `/etc/crowdsec` by default, which I think would also lead to errors down the road. It would be better to create all files through a script and give the services readwrite permissions to `config_paths.config_dir` instead of this approach.
