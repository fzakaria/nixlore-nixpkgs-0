From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Sat, 13 Dec 2025 13:44:47 +0000
Message-ID: <466747.c3649447507@nixpkgs.nixlore.dev>
In-Reply-To: <466747@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#issuecomment-3649447507
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to make qbit_manage generate a working configuration now that I can merge with the configuration defined in nix. However due to the order the functions here are called in qbit_manage

```
def load_config(self):
        """
        Loads and processes the configuration settings for the application.
        """
        self.commands = self.process_config_commands()
        self.data = self.process_config_data()
        self.process_config_settings()
        self.process_config_webhooks()
        self.cat_change = self.data["cat_change"] if "cat_change" in self.data else {}
        self.process_config_apprise()
        self.process_config_notifiarr()
        self.process_config_all_webhooks()
        self.validate_required_sections()
        self.process_config_nohardlinks()
        self.process_config_share_limits()
        self.processs_config_recyclebin()
        self.process_config_directories()
        self.process_config_orphaned()
```

validate_required_sections crashes the program before all the config options are added.

So seems like this solution won't work here.

[RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-balancing-module-option-count) does bring up some good points so I would like to reduce the number of options this module defines.

I guess the only option I have left is to copy the config instead of symlinking it so that qbit_manage can write what it needs to.
