From: "JoePricey" <JoePricey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nextcloud34 & package updates
Date: Mon, 29 Jun 2026 19:18:13 +0000
Message-ID: <536719.c4836121627@nixpkgs.nixlore.dev>
In-Reply-To: <536719@nixpkgs.nixlore.dev>
References: <536719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536719#issuecomment-4836121627
X-GitHub-Login: JoePricey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, looks like the [test](https://github.com/PriceChild/nixpkgs/commit/41fa3acda7f5cb233432a2dc52020650242e2212#diff-6124535304122ff64260f983c0b1f5d9619dba7d204990de66079f6e4267aca0R83) is finding not all node_binary references have been replaced.

```
$ cd ../recognize-12.0.0/
$ grep "get[a-zA-Z]*('node_binary'" recognize/lib/**/*.php 
recognize/lib/Classifiers/Classifier.php:			$this->config->getAppValueString('node_binary', lazy: true),
recognize/lib/Controller/AdminController.php:			exec($this->settingsService->getSetting('node_binary') . ' --version' . ' 2>&1', $output, $returnCode);
recognize/lib/Controller/AdminController.php:			exec($this->settingsService->getSetting('node_binary') . ' ' . __DIR__ . '/../../src/test_libtensorflow.js' . ' 2>&1', $output, $returnCode);
recognize/lib/Controller/AdminController.php:			exec($this->settingsService->getSetting('node_binary') . ' ' . __DIR__ . '/../../src/test_wasmtensorflow.js' . ' 2>&1', $output, $returnCode);
recognize/lib/Controller/AdminController.php:			exec($this->settingsService->getSetting('node_binary') . ' ' . __DIR__ . '/../../src/test_gputensorflow.js' . ' 2>&1', $output, $returnCode);
recognize/lib/Migration/InstallDeps.php:			$existingBinary = $this->config->getAppValueString('node_binary', '', lazy: true);
recognize/lib/Migration/InstallDeps.php:			$binaryPath = $this->config->getAppValueString('node_binary', '', lazy: true);
$ cd ../recognize-11.0.1/
$ grep "get[a-zA-Z]*('node_binary'" recognize/lib/**/*.php 
recognize/lib/Classifiers/Classifier.php:			$this->config->getAppValueString('node_binary'),
recognize/lib/Controller/AdminController.php:			exec($this->settingsService->getSetting('node_binary') . ' --version' . ' 2>&1', $output, $returnCode);
recognize/lib/Controller/AdminController.php:			exec($this->settingsService->getSetting('node_binary') . ' ' . __DIR__ . '/../../src/test_libtensorflow.js' . ' 2>&1', $output, $returnCode);
recognize/lib/Controller/AdminController.php:			exec($this->settingsService->getSetting('node_binary') . ' ' . __DIR__ . '/../../src/test_wasmtensorflow.js' . ' 2>&1', $output, $returnCode);
recognize/lib/Controller/AdminController.php:			exec($this->settingsService->getSetting('node_binary') . ' ' . __DIR__ . '/../../src/test_gputensorflow.js' . ' 2>&1', $output, $returnCode);
recognize/lib/Migration/InstallDeps.php:			$existingBinary = $this->config->getAppValueString('node_binary', '');
recognize/lib/Migration/InstallDeps.php:			$binaryPath = $this->config->getAppValueString('node_binary', '');

```

This is a brittle way of setting these... I'm surprised we can't rely on setting the correct nextcloud node_binary setting in configuration?
