From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: fix compilation for esp-idf framework devices
Date: Thu, 13 Nov 2025 01:05:20 +0000
Message-ID: <451760.c3524627187@nixpkgs.nixlore.dev>
In-Reply-To: <451760@nixpkgs.nixlore.dev>
References: <451760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451760#issuecomment-3524627187
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed, I can confirm the errors I attributed to platformio went away 🤔

Removing kconfiglib fixes that platformio issue as when not in the python path it no longer overrides [this kconfiglib python module](https://github.com/espressif/esp-idf-kconfig/blob/v3.3.0/kconfiglib/__init__.py) in esp-idf which really is just an alias of the [local esp_kconfiglib module](https://github.com/espressif/esp-idf-kconfig/tree/v3.3.0/esp_kconfiglib), but the alias of 'kconfiglib' is still used in esp-idf.
