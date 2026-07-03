From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: escape ini values
Date: Fri, 03 Jul 2026 18:48:51 +0000
Message-ID: <516530.c4878738511@nixpkgs.nixlore.dev>
In-Reply-To: <516530@nixpkgs.nixlore.dev>
References: <516530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516530#issuecomment-4878738511
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I think I agree with you, we shouldn't escape `$` because they might be useful, e.g., `env[PASSWORD_FILE] = "${CREDENTIALS_DIRECTORY}/password"`.
Even the current example for the `services.phpfpm.pools.<name>.phpEnv` option has an entry with a `$`.

Another edge-case that is proving difficult is line breaks (`\n`). I was struggling to understand why [`parse_ini_file`](https://www.php.net/manual/en/function.parse-ini-file.php)/`parse_ini_string` could successfully parse the following config, but `php-fpm` couldn't:
```ini
[pool]
env[long_text] = "Hello
 world"
```
It appears like php-fpm reads the config file line by line (splitting on `\n`) and calls `parse_ini_string` on each line separately, which tries to parse the second and third line of the example above separately, failing. https://github.com/php/php-src/blob/php-8.4.21/sapi/fpm/fpm/fpm_conf.c#L1664-L1716

My workaround for this would be to replace `\n` with `" PHP_EOL "`, which works on all platforms except for Windows ([where `PHP_EOL` is `\r\n` instead](https://github.com/php/php-src/blob/470b424843de999dea9a98998a1f37fa9f7677f8/main/php.h#L55-L72)).  Don't think it matters because these are NixOS options, but I'm not sure if this is too hacky. What do you think?
