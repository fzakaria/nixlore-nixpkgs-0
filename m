From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/open-webui: try to fix the database readonly issue
Date: Wed, 06 Aug 2025 20:36:50 +0000
Message-ID: <431395.c3161532401@nixpkgs.nixlore.dev>
In-Reply-To: <431395@nixpkgs.nixlore.dev>
References: <431395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431395#issuecomment-3161532401
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MayNiklas You can try setting the changes from here manually in your own config  (before updating to 0.6.18) like this:

```nix
services.open-webui = {
	enable = true;
	...
	environment = {
		STATIC_DIR = "${config.services.open-webui.stateDir}/static";
		DATA_DIR = "${config.services.open-webui.stateDir}/data";
		HF_HOME = "${config.services.open-webui.stateDir}/hf_home";
		SENTENCE_TRANSFORMERS_HOME = "${config.services.open-webui.stateDir}/transformers_home";
	};
};
```

then moving your data (`webui.db` `cache/*` `uploads/*` `vector_db/*`) from `${cfg.stateDir}` into `${cfg.stateDir}/data/`

```sh
sudo cp /var/lib/open-webui/webui.db /var/lib/open-webui/data
sudo cp -r /var/lib/open-webui/cache /var/lib/open-webui/data
sudo cp -r /var/lib/open-webui/uploads /var/lib/open-webui/data
sudo cp -r /var/lib/open-webui/vector_db /var/lib/open-webui/data
```

and finally, try to update to the 0.6.18 version of open-webui.

~~However, I'm not entirely sure if this will work as I've lost my own data. Make sure to have a backup at least. :smile:~~

I've just confirmed with @pinage404 that this method works without data loss!
