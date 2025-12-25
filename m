From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phpPackages.phpstan: Failing without composer environment
Date: Thu, 25 Dec 2025 13:21:57 +0000
Message-ID: <474098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474098
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Trying to run the phpstan binary that is installed via nix gives error. But phpstan works within composer.

### Steps to reproduce

```

❯ nix run nixpkgs#phpPackages.phpstan
Fatal error: Uncaught Error: Typed static property olvlvl\ComposerAttributeCollector\Attributes::$collection must not be accessed before initialization in /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/vendor/ondrejmirtes/composer-attribute-collector/src/Attributes.php:143
Stack trace:
#0 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/vendor/ondrejmirtes/composer-attribute-collector/src/Attributes.php(73): olvlvl\ComposerAttributeCollector\Attributes::getCollection()
#1 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/src/DependencyInjection/AutowiredAttributeServicesExtension.php(42): olvlvl\ComposerAttributeCollector\Attributes::findTargetMethodParameters('PHPStan\\Depende...')
#2 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/vendor/nette/di/src/DI/Compiler.php(241): PHPStan\DependencyInjection\AutowiredAttributeServicesExtension->loadConfiguration()
#3 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/vendor/nette/di/src/DI/Compiler.php(211): Nette\DI\Compiler->processExtensions()
#4 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/vendor/nette/di/src/DI/ContainerLoader.php(119): Nette\DI\Compiler->compile()
#5 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/vendor/nette/di/src/DI/ContainerLoader.php(80): Nette\DI\ContainerLoader->generate('Container_e121c...', Array)
#6 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/vendor/nette/di/src/DI/ContainerLoader.php(44): Nette\DI\ContainerLoader->loadFile('Container_e121c...', Array)
#7 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/src/DependencyInjection/Configurator.php(90): Nette\DI\ContainerLoader->load(Array, Array)
#8 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/vendor/nette/bootstrap/src/Bootstrap/Configurator.php(258): PHPStan\DependencyInjection\Configurator->loadContainer()
#9 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/src/DependencyInjection/Configurator.php(212): Nette\Bootstrap\Configurator->createContainer(true)
#10 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/src/DependencyInjection/ContainerFactory.php(161): PHPStan\DependencyInjection\Configurator->createContainer()
#11 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/src/Command/CommandHelper.php(392): PHPStan\DependencyInjection\ContainerFactory->create('/var/tmp//phpst...', Array, Array, Array, Array, '0', NULL, NULL, NULL, NULL)
#12 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/src/Command/AnalyseCommand.php(178): PHPStan\Command\CommandHelper::begin(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput), Array, NULL, NULL, Array, NULL, NULL, '0', false, false, NULL, NULL, true)
#13 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/vendor/symfony/console/Command/Command.php(298): PHPStan\Command\AnalyseCommand->execute(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#14 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/vendor/symfony/console/Application.php(1040): Symfony\Component\Console\Command\Command->run(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#15 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/vendor/symfony/console/Application.php(301): Symfony\Component\Console\Application->doRunCommand(Object(PHPStan\Command\AnalyseCommand), Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#16 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/vendor/symfony/console/Application.php(171): Symfony\Component\Console\Application->doRun(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#17 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/bin/phpstan(130): Symfony\Component\Console\Application->run()
#18 /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/bin/phpstan(131): {closure:/nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/bin/phpstan:13}()
#19 {main}
  thrown in /nix/store/vkwi3spr52hkpcw50yn7v9fniwdn2210-phpstan-2.1.32/share/php/phpstan/vendor/ondrejmirtes/composer-attribute-collector/src/Attributes.php on line 143
```

### Expected behaviour

Command working

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

### System metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.8`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/lrp7nzx3k8myna6hr9vz0liqmqxmkysk-source`

### Notify maintainers


@patka-123 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/474098
