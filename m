From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: fails to build projects based on `esp-idf` framework due to platformio
Date: Mon, 06 Oct 2025 06:39:22 +0000
Message-ID: <442676.c3370114481@nixpkgs.nixlore.dev>
In-Reply-To: <442676@nixpkgs.nixlore.dev>
References: <442676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442676#issuecomment-3370114481
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not very the nix way but just using the esphome container works well : 
```nix
virtualisation.oci-containers.containers.esphome = {
      volumes = [ "/persistent/esphome:/config" ];
      environment.TZ = "Europe/Paris";
      image = "ghcr.io/esphome/esphome";
      extraOptions = [
        "--network=host"
      ];
    };
```
