From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.aider-chat
Date: Wed, 16 Jul 2025 11:24:15 +0000
Message-ID: <425560.c3078135430@nixpkgs.nixlore.dev>
In-Reply-To: <425560@nixpkgs.nixlore.dev>
References: <425560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425560#issuecomment-3078135430
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling these tests masks a runtime failure - @sarahec || @dotlambda please consider reopening this issue
```
Traceback (most recent call last):
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/bin/.aider-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/lib/python3.12/site-packages/aider/main.py", line 1162, in main
    coder.run()
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/lib/python3.12/site-packages/aider/coders/base_coder.py", line 887, in run
    self.run_one(user_message, preproc)
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/lib/python3.12/site-packages/aider/coders/base_coder.py", line 934, in run_one
    list(self.send_message(message))
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/lib/python3.12/site-packages/aider/coders/base_coder.py", line 1429, in send_message
    chunks = self.format_messages()
             ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/lib/python3.12/site-packages/aider/coders/base_coder.py", line 1334, in format_messages
    chunks = self.format_chat_chunks()
             ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/lib/python3.12/site-packages/aider/coders/base_coder.py", line 1281, in format_chat_chunks
    chunks.repo = self.get_repo_messages()
                  ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/lib/python3.12/site-packages/aider/coders/base_coder.py", line 752, in get_repo_messages
    repo_content = self.get_repo_map()
                   ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/lib/python3.12/site-packages/aider/coders/base_coder.py", line 724, in get_repo_map
    repo_content = self.repo_map.get_repo_map(
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/lib/python3.12/site-packages/aider/repomap.py", line 134, in get_repo_map
    files_listing = self.get_ranked_tags_map(
                    ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/lib/python3.12/site-packages/aider/repomap.py", line 598, in get_ranked_tags_map
    result = self.get_ranked_tags_map_uncached(
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/lib/python3.12/site-packages/aider/repomap.py", line 629, in get_ranked_tags_map_uncached
    ranked_tags = self.get_ranked_tags(
                  ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/lib/python3.12/site-packages/aider/repomap.py", line 428, in get_ranked_tags
    tags = list(self.get_tags(fname, rel_fname))
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/lib/python3.12/site-packages/aider/repomap.py", line 253, in get_tags
    data = list(self.get_tags_raw(fname, rel_fname))
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1nimgfv1r24y7kllcg3hs6fb8b9ii135-python3.12-aider-chat-0.85.1/lib/python3.12/site-packages/aider/repomap.py", line 289, in get_tags_raw
    captures = query.captures(tree.root_node)
               ^^^^^^^^^^^^^^
AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
```
