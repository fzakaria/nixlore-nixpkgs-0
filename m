From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpPackages.phpstan: Failing without composer environment
Date: Fri, 23 Jan 2026 08:54:52 +0000
Message-ID: <474098.c3789132020@nixpkgs.nixlore.dev>
In-Reply-To: <474098@nixpkgs.nixlore.dev>
References: <474098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474098#issuecomment-3789132020
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this on stable as well, can we backport the solution?

```
nix run nixpkgs/nixos-25.11#phpPackages.phpstan
```

```
Fatal error: Uncaught Error: Typed static property olvlvl\ComposerAttributeCollector\Attributes::$collection must not be accessed before initialization in /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/vendor/ondrejmirtes/composer-attribute-collector/src/Attributes.php:143
Stack trace:
#0 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/vendor/ondrejmirtes/composer-attribute-collector/src/Attributes.php(73): olvlvl\ComposerAttributeCollector\Attributes::getCollection()
#1 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/src/DependencyInjection/AutowiredAttributeServicesExtension.php(42): olvlvl\ComposerAttributeCollector\Attributes::findTargetMethodParameters('PHPStan\\Depende...')
#2 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/vendor/nette/di/src/DI/Compiler.php(241): PHPStan\DependencyInjection\AutowiredAttributeServicesExtension->loadConfiguration()
#3 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/vendor/nette/di/src/DI/Compiler.php(211): Nette\DI\Compiler->processExtensions()
#4 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/vendor/nette/di/src/DI/ContainerLoader.php(119): Nette\DI\Compiler->compile()
#5 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/vendor/nette/di/src/DI/ContainerLoader.php(80): Nette\DI\ContainerLoader->generate('Container_e8573...', Array)
#6 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/vendor/nette/di/src/DI/ContainerLoader.php(44): Nette\DI\ContainerLoader->loadFile('Container_e8573...', Array)
#7 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/src/DependencyInjection/Configurator.php(90): Nette\DI\ContainerLoader->load(Array, Array)
#8 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/vendor/nette/bootstrap/src/Bootstrap/Configurator.php(258): PHPStan\DependencyInjection\Configurator->loadContainer()
#9 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/src/DependencyInjection/Configurator.php(212): Nette\Bootstrap\Configurator->createContainer(true)
#10 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/src/DependencyInjection/ContainerFactory.php(161): PHPStan\DependencyInjection\Configurator->createContainer()
#11 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/src/Command/CommandHelper.php(392): PHPStan\DependencyInjection\ContainerFactory->create('/tmp/phpstan', Array, Array, Array, Array, '0', NULL, NULL, NULL, NULL)
#12 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/src/Command/AnalyseCommand.php(178): PHPStan\Command\CommandHelper::begin(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput), Array, NULL, NULL, Array, NULL, NULL, '0', false, false, NULL, NULL, true)
#13 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/vendor/symfony/console/Command/Command.php(298): PHPStan\Command\AnalyseCommand->execute(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#14 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/vendor/symfony/console/Application.php(1040): Symfony\Component\Console\Command\Command->run(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#15 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/vendor/symfony/console/Application.php(301): Symfony\Component\Console\Application->doRunCommand(Object(PHPStan\Command\AnalyseCommand), Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#16 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/vendor/symfony/console/Application.php(171): Symfony\Component\Console\Application->doRun(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#17 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/bin/phpstan(130): Symfony\Component\Console\Application->run()
#18 /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/bin/phpstan(131): {closure:/nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/bin/phpstan:13}()
#19 {main}
  thrown in /nix/store/6zckif4fw0js236z86h7a8cs33i3r4ac-phpstan-2.1.32/share/php/phpstan/vendor/ondrejmirtes/composer-attribute-collector/src/Attributes.php on line 143
```

Edit:
Btw. wouldn't a simple version test help catch these kind of errors?
https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/st/stu/package.nix#L22
