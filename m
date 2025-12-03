From: "robert-elles" <robert-elles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud upgrade 32.0.1. -> 32.0.2 is broken
Date: Wed, 03 Dec 2025 07:16:33 +0000
Message-ID: <467390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467390
X-GitHub-Login: robert-elles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I don't know what is wrong lately with the nextcloud maintenance but everytime I upgrade my nextcloud installation is broken. This used to be much better.

Now after the upgrade from 32.0.1. to 32.0.2 the nextcloud-occ commands throws the following error:
`
An unhandled exception has been thrown:
TypeError: OCA\Theming\ThemingDefaults::__construct(): Argument #2 ($appConfig) must be of type OCP\IAppConfig, OC\AppFramework\Services\AppConfig given, called in /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/lib/private/Server.php on line 1033 and defined in /nix/store/kly67a68sf7r7w64h3zdh3h22i7s6c1k-nextcloud-32.0.1/apps/theming/lib/ThemingDefaults.php:42
Stack trace:
#0 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/lib/private/Server.php(1033): OCA\Theming\ThemingDefaults->__construct(Object(OC\AllConfig), Object(OC\AppFramework\Services\AppConfig), Object(OC\L10N\LazyL10N), Object(OC\User\Session), Object(OC\URLGenerator), Object(OC\Memcache\Factory), Object(OCA\Theming\Util), Object(OCA\Theming\ImageManager), Object(OC\App\AppManager), Object(OC\NavigationManager), Object(OCA\Theming\Service\BackgroundService))
#1 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/lib/private/AppFramework/Utility/SimpleContainer.php(169): OC\Server->{closure:OC\Server::__construct():1008}(Object(OC\Server))
#2 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/3rdparty/pimple/pimple/src/Pimple/Container.php(122): OC\AppFramework\Utility\SimpleContainer->{closure:OC\AppFramework\Utility\SimpleContainer::registerService():168}(Object(Pimple\Container))
#3 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/lib/private/AppFramework/Utility/SimpleContainer.php(136): Pimple\Container->offsetGet('ThemingDefaults')
#4 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/lib/private/ServerContainer.php(154): OC\AppFramework\Utility\SimpleContainer->query('ThemingDefaults', true)
#5 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/lib/private/AppFramework/Utility/SimpleContainer.php(45): OC\ServerContainer->query('ThemingDefaults')
#6 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/lib/private/Server.php(1177): OC\AppFramework\Utility\SimpleContainer->get('ThemingDefaults')
#7 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/lib/private/AppFramework/Utility/SimpleContainer.php(169): OC\Server->{closure:OC\Server::__construct():1175}(Object(OC\Server))
#8 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/3rdparty/pimple/pimple/src/Pimple/Container.php(122): OC\AppFramework\Utility\SimpleContainer->{closure:OC\AppFramework\Utility\SimpleContainer::registerService():168}(Object(Pimple\Container))
#9 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/lib/private/AppFramework/Utility/SimpleContainer.php(136): Pimple\Container->offsetGet('OCP\\Defaults')
#10 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/lib/private/ServerContainer.php(154): OC\AppFramework\Utility\SimpleContainer->query('OCP\\Defaults', true)
#11 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/lib/private/AppFramework/Utility/SimpleContainer.php(90): OC\ServerContainer->query('OCP\\Defaults', true)
#12 [internal function]: OC\AppFramework\Utility\SimpleContainer->{closure:OC\AppFramework\Utility\SimpleContainer::buildClassConstructorParameters():77}(Object(ReflectionParameter))
#13 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/lib/private/AppFramework/Utility/SimpleContainer.php(77): array_map(Object(Closure), Array)
#14 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/lib/private/AppFramework/Utility/SimpleContainer.php(69): OC\AppFramework\Utility\SimpleContainer->buildClassConstructorParameters(Object(ReflectionMethod))
#15 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/lib/private/Console/Application.php(55): OC\AppFramework\Utility\SimpleContainer->{closure:OC\AppFramework\Utility\SimpleContainer::buildClass():67}(Object(OC\Console\Application))
#16 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/console.php(84): OC\Console\Application->loadCommands(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#17 /nix/store/knymnpiy6ncjakwzi33vhafiljzr7q2q-nextcloud-32.0.2/occ(33): require_once('/nix/store/knym...')
#18 {main}
`

### Steps to reproduce

Upgrade to latest unstable

### Expected behaviour

works smoothly

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lsi2pw7rhh52lgx7n5grdc2jf3ip4yr8-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467390
