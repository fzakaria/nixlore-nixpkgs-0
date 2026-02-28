From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frigate: 0.16.4 -> 0.17.0
Date: Sat, 28 Feb 2026 02:25:07 +0000
Message-ID: <494409.c3976145320@nixpkgs.nixlore.dev>
In-Reply-To: <494409@nixpkgs.nixlore.dev>
References: <494409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494409#issuecomment-3976145320
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
# https://docs.frigate.video/configuration/object_detectors/#yolov9
model = {
  model_type = "yolo-generic";
  width = 320;
  height = 320;
  path = pkgs.fetchurl {
    url = "https://github.com/dbro/frigate-detector-edgetpu-yolo9/releases/download/v1.0/yolov9-s-relu6-best_320_int8_edgetpu.tflite";
    hash = "sha256-SaOOd0ObR10NJZptn+fqMvyqWN43SEmd0SCs7rrZxZE=";
  };
  labelmap_path = pkgs.fetchurl {
    url = "https://raw.githubusercontent.com/dbro/frigate-detector-edgetpu-yolo9/refs/heads/main/labels-coco17.txt";
    hash = "sha256-lHWPeThukSJ3b4/co1gxhNCtfJTHyH9mGuUT/sRd2NY=";
  };
};
```

yolov9 model for use with edgetpu (coral) devices.
