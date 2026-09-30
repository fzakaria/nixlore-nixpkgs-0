From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] speech-to-phrase: init at 1.4.3
Date: Wed, 30 Sep 2026 16:14:18 +0000
Message-ID: <544252.c5915167149@nixpkgs.nixlore.dev>
In-Reply-To: <544252@nixpkgs.nixlore.dev>
References: <544252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544252#issuecomment-5915167149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, but I use this:

```nix
systemd.services = {
    speech-to-phrase = lib.recursiveUpdate slib.systemd.serviceDefaults {
      after = [ "home-assistant.service" ];
      script = lib.concatStringsSep " " [
        (lib.getExe pkgs.speech-to-phrase)
        "--models-dir" "\"$STATE_DIRECTORY/models\""
        "--train-dir" "\"$STATE_DIRECTORY/train\""
        # "--custom-sentences-dir" ""
        "--uri 'tcp://127.0.0.1:10400'"
        "--hass-websocket-uri" "ws://127.0.0.1:${toString slib.ports.home-assistant}/api/websocket"
        "--retrain-on-start"
        "--retrain-on-connect"
        "--retrain-seconds" "300"
      ];
      serviceConfig = {
        EnvironmentFile = config.sops.templates."speech-to-phrase/environment".path;
        Group = "speech-to-phrase";
        StateDirectory = "speech-to-phrase";
        User = "speech-to-phrase";
        # TODO: hardening
      };
    };
};
```
