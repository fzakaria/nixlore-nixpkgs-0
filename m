From: "sentros" <sentros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onnxruntime: Crashes on AMD due to OpenVINO
Date: Wed, 30 Sep 2026 08:35:26 +0000
Message-ID: <560185.c5907409572@nixpkgs.nixlore.dev>
In-Reply-To: <560185@nixpkgs.nixlore.dev>
References: <560185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560185#issuecomment-5907409572
X-GitHub-Login: sentros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to circumvent this problem by making OpenVINO ignore the AMD iGPU by:


```
    services.immich.machine-learning = {
      environment = {
        ONEAPI_DEVICE_SELECTOR = "*:cpu";
      };
    };
```
