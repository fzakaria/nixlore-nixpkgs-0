From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchdata: disable test that times out on Darwin
Date: Thu, 27 Nov 2025 00:09:39 +0000
Message-ID: <465432.c3583604682@nixpkgs.nixlore.dev>
In-Reply-To: <465432@nixpkgs.nixlore.dev>
References: <465432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465432#issuecomment-3583604682
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be worth disabling additional tests to speed the build time:
```sh
============================= slowest 10 durations =============================
444.68s call     test/stateful_dataloader/test_dataloader.py::IntegrationTestDataLoaderDataPipe::test_shuffler_iterdatapipe
308.63s call     test/stateful_dataloader/test_dataloader.py::TestDataLoader::test_iterable_style_dataset
250.58s call     test/stateful_dataloader/test_hugging_face.py::TestStatefulDataLoaderIterable_shard0::test_mp_pw
239.46s call     test/stateful_dataloader/test_state_dict.py::TestStatefulDataLoaderGeneratorNoState_shard2::test_mp_every_n_steps
231.20s call     test/stateful_dataloader/test_state_dict.py::TestStatefulDataLoaderGenerator_shard2::test_mp_every_n_steps
226.31s call     test/stateful_dataloader/test_state_dict.py::TestStatefulDataLoaderGenerator_shard2::test_mp_pw
225.37s call     test/stateful_dataloader/test_state_dict.py::TestStatefulDataLoaderGeneratorNoState_shard2::test_mp_pw
225.03s call     test/stateful_dataloader/test_dataloader.py::TestDataLoaderPersistentWorkers::test_iterable_style_dataset
206.26s call     test/stateful_dataloader/test_state_dict.py::TestStatefulDataLoaderGenerator_shard2::test_mp_x
205.95s call     test/stateful_dataloader/test_hugging_face.py::TestStatefulDataLoaderIterable_shard0::test_mp_every_n_steps
```
