From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts: add coverage script
Date: Mon, 15 Jun 2026 21:21:27 +0000
Message-ID: <530162.c4712551731@nixpkgs.nixlore.dev>
In-Reply-To: <530162@nixpkgs.nixlore.dev>
References: <530162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530162#issuecomment-4712551731
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SandaruKasa you may find this interesting

Oh yeah, looks cool!

---

Some ideas:

- Probably might make sense to also add `enableParallelBuilding` and friends (https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4710988930)

- Also maybe some explanation for what the outputted values mean / what their desired state is.

- Maybe `languageAttrs` should be subdivided per-language, to avoid potential name collisions.

- Also include attr path? Like `[ "python3Packages" "co2signal" ]` for `python3.13-co2signal-0.4.2`

- Maybe something like

```json
{
  "name": "python3.13-co2signal-0.4.2",
  "pname": "co2signal",
  "version": "0.4.2",
  "attributes": {
    "common": {  
      "__structuredAttrs": false,
      "strictDeps": true,
    },
    "python": {
      "pyproject": false,
      "pythonImportsCheck": true
    }
  }
}
```
?
