From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.openwakeword: init at 0.6.0
Date: Tue, 05 May 2026 18:26:29 +0000
Message-ID: <516731.rc3190674046@nixpkgs.nixlore.dev>
In-Reply-To: <516731@nixpkgs.nixlore.dev>
References: <516731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516731#discussion_r3190674046
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openwakeword/default.nix b/pkgs/development/python-modules/openwakeword/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "An open-source audio wake word detection library";
> +    homepage = "https://github.com/dscripka/openWakeWord";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ZachDavies ];
> +  };

`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary

[^1]: `with` before small scopes, like lists, is fine

```suggestion
  meta = {
    description = "An open-source audio wake word detection library";
    homepage = "https://github.com/dscripka/openWakeWord";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ ZachDavies ];
  };
```
