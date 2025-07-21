From: "Zuruuh" <Zuruuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: include the `tokenizer` extension
Date: Mon, 21 Jul 2025 09:39:28 +0000
Message-ID: <427092.c3095933391@nixpkgs.nixlore.dev>
In-Reply-To: <427092@nixpkgs.nixlore.dev>
References: <427092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427092#issuecomment-3095933391
X-GitHub-Login: Zuruuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔
> Why would we need to run index:build when a simple --version highlight the issue ?!

Running with `--version` **does not** highlight the issue. Sorry if I phrased it badly, but I meant that simply running `phpactor --version` would print correctly.

BUT actually trying to use the program's LSP or index would actually fail. Also I asked because from what I can tell there is already a `versionCheckHook` in the package definition ?
```
$ nix run nixpkgs-unstable#phpactor -- --version
Phpactor 2025.04.17.0

$ nix run nixpkgs-unstable#phpactor -- index:build
Building job...done
Building index:

Fatal error: Uncaught Error: Undefined constant "Microsoft\PhpParser\T_CLASS_C" in /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/vendor/phpactor/tolerant-php-parser/src/PhpTokenizer.php:227
Stack trace:
#0 /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/vendor/phpactor/tolerant-php-parser/src/TokenStreamProviderFactory.php(12): [constant expression]()
#1 /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/vendor/phpactor/tolerant-php-parser/src/Parser.php(170): Microsoft\PhpParser\TokenStreamProviderFactory::GetTokenStreamProvider('<?php\n\ndeclare(...')
#2 /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/vendor/phpactor/tolerant-php-parser/src/Parser.php(181): Microsoft\PhpParser\Parser->makeLexer('<?php\n\ndeclare(...')
#3 /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/lib/Indexer/Adapter/Tolerant/TolerantIndexBuilder.php(68): Microsoft\PhpParser\Parser->parseSourceFile('<?php\n\ndeclare(...', 'file:///Users/Y...')
#4 /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/lib/Indexer/Model/IndexJob.php(32): Phpactor\Indexer\Adapter\Tolerant\TolerantIndexBuilder->index(Object(Phpactor\TextDocument\StandardTextDocument))
#5 /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/lib/Indexer/Extension/Command/IndexBuildCommand.php(85): Phpactor\Indexer\Model\IndexJob->generator()
#6 /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/lib/Indexer/Extension/Command/IndexBuildCommand.php(56): Phpactor\Indexer\Extension\Command\IndexBuildCommand->buildIndex(Object(Symfony\Component\Console\Output\ConsoleOutput), NULL)
#7 /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/vendor/symfony/console/Command/Command.php(326): Phpactor\Indexer\Extension\Command\IndexBuildCommand->execute(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#8 /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/vendor/symfony/console/Application.php(1078): Symfony\Component\Console\Command\Command->run(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#9 /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/vendor/symfony/console/Application.php(324): Symfony\Component\Console\Application->doRunCommand(Object(Phpactor\Indexer\Extension\Command\IndexBuildCommand), Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#10 /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/lib/Application.php(48): Symfony\Component\Console\Application->doRun(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#11 /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/vendor/symfony/console/Application.php(175): Phpactor\Application->doRun(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#12 /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/bin/phpactor(46): Symfony\Component\Console\Application->run(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#13 {main}
  thrown in /nix/store/wz0a2h6r6xms8l9xgjfw7wnm89z55h4f-phpactor-2025.04.17.0/share/php/phpactor/vendor/phpactor/tolerant-php-parser/src/PhpTokenizer.php on line 227
```
