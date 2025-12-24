From: "kalyanoliveira" <kalyanoliveira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: bugs and settings limitations
Date: Wed, 24 Dec 2025 13:18:16 +0000
Message-ID: <433058.c3689773596@nixpkgs.nixlore.dev>
In-Reply-To: <433058@nixpkgs.nixlore.dev>
References: <433058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433058#issuecomment-3689773596
X-GitHub-Login: kalyanoliveira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@njdom24 great, so this should be definitive proof that the option is not working as it should, right? since there is no mention of a configuration file under `CGroup` (unlike your pasted output, which did), and yet my nix-repl shows that `settings.capture` is set to value `"kms"`:

```
nix-repl> :p config.services.sunshine
{
  applications = {
    apps = [ ];
    env = { };
  };
  autoStart = true;
  capSysAdmin = true;
  enable = true;
  openFirewall = false;
  package = «derivation /nix/store/lpz1mw0al4hmd7n4h2qslk5vw7fv34h4-sunshine-2025.924.154138.drv»;
  settings = {
    capture = "kms";
    port = 47989;
  };
}



[horyzon@laptop-nixos:~]$ systemctl --user status sunshine.service 
● sunshine.service - Self-hosted game stream host for Moonlight
     Loaded: loaded (/etc/systemd/user/sunshine.service; enabled; preset: ignored)
     Active: active (running) since Wed 2025-12-24 13:10:42 UTC; 1min 53s ago
 Invocation: f56790f592c04efa89449fc481d46321
   Main PID: 2174 (sunshine)
      Tasks: 16 (limit: 18758)
     Memory: 185.9M (peak: 251.8M)
        CPU: 663ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/sunshine.service
             └─2174 /nix/store/xnjcp00h6zxrwg9lsms9caqpsia5i5hq-sunshine-2025.924.154138/bin/sunshine
```
