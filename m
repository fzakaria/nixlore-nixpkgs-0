From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 15 Apr 2026 15:45:26 +0000
Message-ID: <446307.c4253459588@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4253459588
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! I am experiencing another bug related to crowdsec.service being incapable of loading due to it not having permissions to read config.yaml.

Could you please post the error message which you are getting?
It works on the machine of others (as well as the tests) and the file, although being in `/nix/store`, is readable for everyone.

> Furthermore, you allow users to define the config_dir (as per the [config docs](https://docs.crowdsec.net/docs/configuration/crowdsec_configuration/#config_dir)) but write the files to /etc/crowdsec by default, which I think would also lead to errors down the road. It would be better to create all files through a script and give the services readwrite permissions to config_paths.config_dir instead of this approach.

I'm aware of this and if I recall correctly, I already mentioned that little "issue" above somewhere in the history.
However, I've decided to use `environment.etc` for now to keep things simple for now.
Your setup for example doesn't remove the removed notifications from the declaration which [this issue](https://github.com/NixOS/nixpkgs/issues/458206) reports.
Of course, one way would be to _always_ remove all files and directories of the setup again and again which I don't know is a nicer solution, although it would fix the issue that, if the user specifies a different `config_dir` that everything else should work fine. However, I'm open to discuss that in a follow-up PR as this PR is already big and tested enough and I don't want to apply any big changes if possible, only necessary fixes to get this PR (hopefully) merged.
