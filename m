From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.powercalc: init at 1.20.0
Date: Thu, 02 Oct 2025 11:26:17 +0000
Message-ID: <447189.c3360696494@nixpkgs.nixlore.dev>
In-Reply-To: <447189@nixpkgs.nixlore.dev>
References: <447189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447189#issuecomment-3360696494
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good start:
```nix
nativeCheckInputs = [
  aioresponses
  pytest-homeassistant-custom-component
  pytestCheckHook
];

preCheck = ''
  patchShebangs --build tests/setup.sh
  tests/setup.sh
'';
```
