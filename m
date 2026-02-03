From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanboard: settings array is not applied
Date: Tue, 03 Feb 2026 13:55:40 +0000
Message-ID: <485617.c3841478451@nixpkgs.nixlore.dev>
In-Reply-To: <485617@nixpkgs.nixlore.dev>
References: <485617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485617#issuecomment-3841478451
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the [Docker configuration example](https://github.com/kanboard/kanboard/blob/b47de2db0804132ab6c5eb7239bdf5abbb56a4b5/docker/etc/php84/php-fpm.d/env.conf#L13-L16), it seems that environment variables might be sufficient. You may want to verify that PLUGINS_DIR is writable, since ROOT_DIR may not be writable on NixOS.

```php
// Plugins settings
defined('PLUGINS_DIR') or define('PLUGINS_DIR', getenv('PLUGINS_DIR') ?: ROOT_DIR.DIRECTORY_SEPARATOR.'plugins');
defined('PLUGIN_API_URL') or define('PLUGIN_API_URL', getenv('PLUGIN_API_URL') ?: 'https://kanboard.org/plugins.json');
defined('PLUGIN_INSTALLER') or define('PLUGIN_INSTALLER', strtolower(getenv('PLUGIN_INSTALLER')) === 'true'); // Disabled by default for security reasons
```
