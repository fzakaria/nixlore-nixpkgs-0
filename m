From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.phpstan: 2.1.29 -> 2.1.31
Date: Fri, 24 Oct 2025 22:04:57 +0000
Message-ID: <449898.c3445062578@nixpkgs.nixlore.dev>
In-Reply-To: <449898@nixpkgs.nixlore.dev>
References: <449898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449898#issuecomment-3445062578
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

This PR broke PHPStan.

```
❯ ./result/bin/phpstan
Fatal error: Uncaught Error: Typed static property olvlvl\ComposerAttributeCollector\Attributes::$collection must not be accessed before initialization in /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/vendor/ondrejmirtes/composer-attribute-collector/src/Attributes.php:143
Stack trace:
#0 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/vendor/ondrejmirtes/composer-attribute-collector/src/Attributes.php(73): olvlvl\ComposerAttributeCollector\Attributes::getCollection()
#1 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/src/DependencyInjection/AutowiredAttributeServicesExtension.php(41): olvlvl\ComposerAttributeCollector\Attributes::findTargetMethodParameters('PHPStan\\Depende...')
#2 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/vendor/nette/di/src/DI/Compiler.php(241): PHPStan\DependencyInjection\AutowiredAttributeServicesExtension->loadConfiguration()
#3 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/vendor/nette/di/src/DI/Compiler.php(211): Nette\DI\Compiler->processExtensions()
#4 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/vendor/nette/di/src/DI/ContainerLoader.php(119): Nette\DI\Compiler->compile()
#5 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/vendor/nette/di/src/DI/ContainerLoader.php(80): Nette\DI\ContainerLoader->generate('Container_b2bcb...', Array)
#6 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/vendor/nette/di/src/DI/ContainerLoader.php(44): Nette\DI\ContainerLoader->loadFile('Container_b2bcb...', Array)
#7 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/src/DependencyInjection/Configurator.php(90): Nette\DI\ContainerLoader->load(Array, Array)
#8 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/vendor/nette/bootstrap/src/Bootstrap/Configurator.php(258): PHPStan\DependencyInjection\Configurator->loadContainer()
#9 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/src/DependencyInjection/Configurator.php(212): Nette\Bootstrap\Configurator->createContainer(true)
#10 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/src/DependencyInjection/ContainerFactory.php(161): PHPStan\DependencyInjection\Configurator->createContainer()
#11 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/src/Command/CommandHelper.php(392): PHPStan\DependencyInjection\ContainerFactory->create('/tmp/phpstan', Array, Array, Array, Array, '0', NULL, NULL, NULL, NULL)
#12 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/src/Command/AnalyseCommand.php(178): PHPStan\Command\CommandHelper::begin(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput), Array, NULL, NULL, Array, NULL, NULL, '0', false, false, NULL, NULL, true)
#13 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/vendor/symfony/console/Command/Command.php(298): PHPStan\Command\AnalyseCommand->execute(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#14 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/vendor/symfony/console/Application.php(1040): Symfony\Component\Console\Command\Command->run(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#15 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/vendor/symfony/console/Application.php(301): Symfony\Component\Console\Application->doRunCommand(Object(PHPStan\Command\AnalyseCommand), Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#16 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/vendor/symfony/console/Application.php(171): Symfony\Component\Console\Application->doRun(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#17 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/bin/phpstan(127): Symfony\Component\Console\Application->run()
#18 /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/bin/phpstan(128): {closure:/nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/bin/phpstan:13}()
#19 {main}
  thrown in /nix/store/rz414m4nbpjjbh39qhr5sb9vyj4m9sa8-phpstan-2.1.31/share/php/phpstan/vendor/ondrejmirtes/composer-attribute-collector/src/Attributes.php on line 143

```
